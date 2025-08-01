<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*, javax.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
table, th, td{
border:1px solid #ccc;
border-collapse: collapse;
}
th, td{padding: 10px 20px;}
</style>
</head>
<body>
<form>
<label>아이디 : <input type="text" name="id" /></label>
<label>이름 : <input type="text" name="name" /></label>
<label>생년월일 : <input type="text" name="birth" /></label>
<input type="submit" value="등록"/> 
</form>
<%
String user_id = request.getParameter("id");
String name = request.getParameter("name");
String birth = request.getParameter("birth");

Connection conn = null;
Statement stmt = null;
ResultSet rs = null;
PreparedStatement pstmt = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection("jdbc:mysql://localhost:3305/Member", "root", "1234");
    
    if(user_id != null && name != null){
    	String insertsql = ("INSERT into memberinfo(user_id, name, birth) values (?, ?, ?)");
        pstmt = conn.prepareStatement(insertsql);
        pstmt.setString(1, user_id);
        pstmt.setString(2, name);
        pstmt.setString(3, birth);
        pstmt.executeUpdate();
    }
    String sql = "SELECT * FROM memberinfo";
    stmt = conn.createStatement();
    rs = stmt.executeQuery(sql);
%>
<table>
<tr>
<th>아이디</th><th>사용자 이름</th><th>생년월일</th>
</tr>
<%    
	while(rs.next()){
%>
<tr>
<td><%= rs.getString("user_id") %></td>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("birth") %></td>
</tr>    
<%	}
} catch (SQLException e) {
    out.println("데이터베이스 오류: " + e.getMessage());
} catch (ClassNotFoundException e) {
    out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
} finally {
    try {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    } catch (SQLException e) {
        out.println("리소스를 닫는 도중 오류 발생: " + e.getMessage());
    }
}

%>
</table>
</body>
</html>