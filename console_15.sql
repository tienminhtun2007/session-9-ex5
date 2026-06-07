create table Sales (
                       sale_id serial primary key,
                       customer_id int,
                       amount numeric(12,2),
                       sale_date date
);

insert into Sales (
    customer_id,
    amount,
    sale_date
)
values
    (1, 500000, '2024-01-10'),
    (1, 700000, '2024-01-15'),
    (2, 300000, '2024-02-01'),
    (2, 900000, '2024-02-05'),
    (3, 1500000, '2024-03-12'),
    (4, 200000, '2024-03-20'),
    (4, 450000, '2024-04-01');

create procedure calculate_total_sales(
    start_date date,
    end_date date,
    out total numeric
)
    language plpgsql
as $$
begin
    select coalesce(sum(amount), 0)
    into total
    from Sales
    where sale_date between start_date and end_date;
end;
$$;

call calculate_total_sales('2024-01-01', '2024-01-31', null);