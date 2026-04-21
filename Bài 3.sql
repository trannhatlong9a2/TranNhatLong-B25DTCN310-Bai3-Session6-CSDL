-- input:
-- gom nhóm: Group by -> gom dữ liệu theo id 
-- Đếm tổng đơn : Sử dụng count để lấy tất cả bản ghi (bất kẻ trạng thái)
-- Đếm số đơn bị hủy: Dùng case when để kiếm tra 
-- -Mỗi đơn hàng thì kiểm tra xem có trạng thái là 'cancelled' thì tính là 1,ngược lại là 0
-- -Dùng sum cộng tất cả các giá trị mang trạng thái là 1 đó lại -> ra tổng đơn bị hủy
-- -Dùng having lọc những người thỏa mãn đồng thời 2 cái (>=10 đơn tổng và >5 đơn hủy) sau khi đã tính toán xong

-- Cách sửa:
select user_id,
	   count(*) as total_bookings,
       sum(case
				when status = 'cancelled' then 1
                else 0
                end) as cancelled_bookings
from Bookings
group by user_id
having count(*) >= 10 and 
sum(case
				when status = 'cancelled' then 1
                else 0
                end) > 5;
