select *
from retail_sales rs

select COUNT(*) as cnt
from retail_sales rs

select *
from retail_sales rs 
where transactions_id is null

select *
from retail_sales rs 
where sale_date is null

select *
from retail_sales rs 
where transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
	or gender is null
	or category is null
	or quantiy is null
	or price_per_unit is null
	or cogs is null
	or total_sale is null
	
delete	
from retail_sales rs 
where transactions_id is null
	or sale_date is null
	or sale_time is null
	or customer_id is null
	or gender is null
	or category is null
	or quantiy is null
	or price_per_unit is null
	or cogs is null
	or total_sale is null

select count(*)
from retail_sales rs 

--How many unique customers we have--
select count(distinct customer_id)
from retail_sales rs 

select count(distinct category)
from retail_sales rs 

select distinct category
from retail_sales rs 

---Data Analysis and kei business problems

--all coulumns for sales made on '2022-11-05'

select *
from retail_sales rs 
where sale_date = '2022-11-05'

--all transactions where the category is clothing and qty sold is more then 10 in the month Now-2022

select *
from retail_sales rs 
where category = 'Clothing'
	and	quantiy > 3 
	and (sale_date >= '2022-11-01' and sale_date <= '2022-11-30')

select *
from retail_sales rs 
where category = 'Clothing'
	and
	quantiy >= 4 
	and 
	to_char(sale_date, 'YYYY-MM') = '2022-11'

-- calculate the total sales for each category

select 
	category, 
	SUM(total_sale) as total_sales,
	COUNT(quantiy)
from retail_sales rs 
group by category 


select 
	category, 
	SUM(total_sale) as total_sales,
	COUNT(quantiy)
from retail_sales rs 
group by 1

--find the average age of customers who purchased items from the 'Beauty' category

select round(AVG(age), 0)
from retail_sales rs 
where category = 'Beauty'


--find all transactions where the total_sale greater then 1000

select *
from retail_sales rs 
where total_sale > 1000

--find the total number of transactions made by each gender in each category

select category, gender, COUNT(transactions_id )
from retail_sales rs 
group by category , gender
order by category , gender

--calculate the average sale for each month. find out best selling month in each year

with t1 as (
select 
	extract(year from sale_date) as sales_year, 
	extract (month from sale_date) as month_sale, 
	AVG(total_sale) as avg_sales,
	RANK() over (partition by extract(year from sale_date) order by AVG(total_sale) desc) as rnk
from retail_sales rs 
group by 1, 2
order by sales_year, AVG(total_sale) desc)
select *
from t1
where rnk = 1


select 
	extract(year from sale_date) as sales_year, 
	extract (month from sale_date) as month_sale, 
	sum(total_sale) as total_sales
from retail_sales rs
group by 1, 2
order by sales_year, total_sales desc

--find the top 5 customers based on the highest total sales

select 
	customer_id, 
	sum(total_sale) as total_sales
from retail_sales rs
group by 1
order by total_sales desc
limit 5

--find the number of unique customers who purchased items from each category

select customer_id , COUNT(distinct category) as cat_qty
from retail_sales rs 
group by 1
having COUNT(distinct category) = 3


select category , COUNT(distinct customer_id ) as cast_qty
from retail_sales rs 
group by 1

--create each shift and number of orders (example Morning <=12, afternoon between 12 & 17, Evening > 17)
with t2
as 
(
select 
	transactions_id, 
	sale_time,
	extract (hour from sale_time),
	case 
		when extract (hour from sale_time) < 12 then 'Morning'
		when extract (hour from sale_time) between 12 and 17 then 'Afternoon'
		else 'Evening'
	end as order_time
from retail_sales rs 
)
select t2.order_time, count(t2.transactions_id) as cnt
from t2
group by 1

