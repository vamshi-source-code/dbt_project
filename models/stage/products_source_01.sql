{{config(materialized='table')}}

with products as (
    select * from {{source('vamshi_products','products')}}
),
orders as (select * from {{source('vamshi_products','orders')}})

select * from products inner join orders using(productid)