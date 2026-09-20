From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: disable broken test
Date: Sun, 20 Sep 2026 10:26:35 +0000
Message-ID: <565197.patch.9e75c5bdcee8@nixpkgs.nixlore.dev>
In-Reply-To: <565197@nixpkgs.nixlore.dev>
References: <565197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565197/commits/9e75c5bdcee82081a2c0d7620bce0d776533109b
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the last libreoffice update, several tests in
sw/qa/extras/uiwriter/uiwriter4.cxx were disabled, but one test still
consistently fails on aarch64-linux. When running the disabled tests
individually they pass, but they fail when running the whole uiwriter4
test suite in one go. It appears the root cause is actually the earlier
test "testTdf98446_switch_to_single_page_on_hide_whitespace" mutating
some state in the shared document engine which pollutes the following
unit tests' environment.
---
 .../skip-broken-tests-stable.patch            | 38 ++++---------------
 1 file changed, 7 insertions(+), 31 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
index cec4f1da44a5..1258e55db63b 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
@@ -312,41 +312,17 @@ index 59571bcdf03f..7853bc378951 100644
 
      uno::Reference<beans::XPropertySet> xStyle(
 diff --git i/sw/qa/extras/uiwriter/uiwriter4.cxx w/sw/qa/extras/uiwriter/uiwriter4.cxx
-index a4c3b4a62bbc..8a41e4a9b2ed 100644
+index 72a1b5eece2f..bea5802ebb5a 100644
 --- i/sw/qa/extras/uiwriter/uiwriter4.cxx
 +++ w/sw/qa/extras/uiwriter/uiwriter4.cxx
-@@ -94,6 +94,7 @@ void SwUiWriterTest4::mergeDocs(const char* aDestDoc, const char* aInsertDoc)
-
- CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96515)
- {
-+    return; // assertion failed?
-     // Enable hide whitespace mode.
-     createSwDoc();
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-@@ -552,6 +553,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96943)
-
- CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96536)
- {
-+    return; // fails on aarch64
-     // Enable hide whitespace mode.
-     createSwDoc();
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-@@ -963,6 +965,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testRemoveBookmarkTextAndAddNewAfterReload
-
- CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96961)
+@@ -116,6 +116,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96515)
+ 
+ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf98446_switch_to_single_page_on_hide_whitespace)
  {
-+    return; // fails on aarch64
-     // Insert a page break.
++    return; // test leaks state that causes issues with following tests
      createSwDoc();
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-@@ -2105,6 +2108,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf106736)
-
- CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testMsWordCompTrailingBlanks)
- {
-+    return; // fails on aarch64
-     // The option is true in settings.xml
-     createSwDoc("MsWordCompTrailingBlanksTrue.odt");
-     SwDoc* pDoc = getSwDoc();
+ 
+     SwDocShell* pDocShell = getSwDocShell();
 diff --git i/vcl/qa/cppunit/pdfexport/pdfexport.cxx w/vcl/qa/cppunit/pdfexport/pdfexport.cxx
 index 7766c3aa3e76..bb00df6ba673 100644
 --- i/vcl/qa/cppunit/pdfexport/pdfexport.cxx
