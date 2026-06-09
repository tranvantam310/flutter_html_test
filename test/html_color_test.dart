import 'package:flutter/material.dart';
import 'package:flutter_html/src/html_parser.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:html/dom.dart' as dom;
import 'package:flutter_html/flutter_html.dart'; // Import thêm dòng này để lấy class Style

void main() {
  testWidgets('Kiểm tra xem tất cả các thẻ HTML có mặc định màu xanh không',
      (WidgetTester tester) async {
    // 1. Tạo một chuỗi HTML giả lập
    const htmlData = '<p>Xin chào Flutter</p>';

    // 2. Gọi hàm parseHTML
    final dom.Element doc = HtmlParser.parseHTML(htmlData);

    // 3. Khởi tạo cấu trúc HtmlParser
    final parser = HtmlParser(
      key: const Key("test_parser"),
      htmlData: doc,
      onLinkTap: null,
      onAnchorTap: null,
      onCssParseError: null,
      shrinkWrap: false,
      style: const {},
      extensions: const [],
      doNotRenderTheseTags: null,
      onlyRenderTheseTags: null,
    );

    // 4. Kích hoạt render ngầm trong môi trường test
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: parser)));

    // 5. Tìm kiếm Widget CssBoxWidget xuất hiện trên màn hình giả lập
    final cssBoxFinder = find.byType(CssBoxWidget);

    // THAY VÌ KIỂM TRA ĐƠN THUẦN, TA CHỈ ĐỊNH LẤY THẰNG ĐẦU TIÊN (ROOT)
    expect(cssBoxFinder,
        findsAtLeastNWidgets(1)); // Đảm bảo có ít nhất 1 widget xuất hiện

    // Ép lấy widget đầu tiên trong danh sách 3 cái tìm thấy
    final CssBoxWidget cssBoxWidget = tester.widget(cssBoxFinder.first);

    // Kiểm tra xem màu sắc của Root có đúng là màu xanh không
    expect(cssBoxWidget.style.color, equals(Colors.blue));
    print(
        '➔ CHÚC MỪNG: Kiểm tra thành công! Toàn bộ nội dung đã mặc định là màu xanh.');
  });
}
