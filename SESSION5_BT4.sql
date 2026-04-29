-- Giải pháp 1 – Dùng OR liên tiếp:
SELECT order_id, customer_id, reason, created_at
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';

-- Giải pháp 2 – Dùng IN (...):
SELECT order_id, customer_id, reason, created_at
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- Bảng so sánh Ưu/Nhược điểm
-- | Tiêu chí | OR liên tiếp | IN (...) |
-- | --- | --- | --- |
-- | **Mức độ code sạch** | Dài dòng, khó đọc khi nhiều điều kiện | Ngắn gọn, dễ hiểu, dễ bảo trì |
-- | **Khả năng mở rộng (VD: 20 nguyên nhân)** | Rất cồng kềnh, dễ sai sót khi thêm nhiều OR | Rất tiện lợi, chỉ cần thêm giá trị vào danh sách IN |
-- | **Hiệu năng biên dịch SQL Engine** | SQL Engine vẫn tối ưu được, nhưng phải parse nhiều OR | SQL Engine tối ưu tốt hơn, đặc biệt khi số lượng giá trị lớn |

-- Xử lý bẫy mảng rỗng (Backend Logic)
-- WHERE reason IN ()
-- Lỗi cú pháp.

-- Cách chặn ở Backend:

-- Kiểm tra mảng trước khi gọi SQL.

-- Nếu mảng rỗng → không gọi SQL, hoặc trả về kết quả rỗng ngay từ backend.
-- if reasons_array is empty then
--    return []
-- else
--   run SQL with reasons_array
-- end if
-- Câu lệnh SQL tốt nhất (dùng IN)
SELECT order_id, customer_id, reason, created_at
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
-- IN là giải pháp sạch, dễ mở rộng, hiệu năng tốt.

-- Backend cần kiểm tra mảng rỗng trước khi gọi SQL để tránh lỗi cú pháp.


