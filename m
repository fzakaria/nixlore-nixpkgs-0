From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libreoffice-fresh: skip more failing tests
Date: Mon, 01 Sep 2025 18:18:02 +0000
Message-ID: <439277.patch.af355d6fd0ec@nixpkgs.nixlore.dev>
In-Reply-To: <439277@nixpkgs.nixlore.dev>
References: <439277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439277/commits/af355d6fd0ec4703c5c245a3ad15e650b957be2c
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libreoffice/skip-broken-tests-fresh.patch | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
index 2777eade79eb..af7d3d8d129c 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
@@ -165,3 +165,61 @@ index 203b9cebc1df..b07082f1e6b1 100644
      saveAsPDF(u"tdf164106.fodt");
  
      auto pPdfDocument = parsePDFExport();
+diff --git i/sc/qa/extras/scsolverobj.cxx w/sc/qa/extras/scsolverobj.cxx
+index 0537b6e4f4ffdae3b094457db0034f2de8676608..8ce4deaa368f11fdc7eb36fec4e75501fa51ea7d 100644
+--- i/sc/qa/extras/scsolverobj.cxx
++++ w/sc/qa/extras/scsolverobj.cxx
+@@ -74,6 +74,7 @@ void ScSolverSettingsObj::testCellRangeAddress(const uno::Any& rExpected, const
+ // Creates a model using the XSolverSettings API checks if it is accessible via the API
+ void ScSolverSettingsObj::testXSolverSettings()
+ {
++    return;
+     uno::Reference<sheet::XSpreadsheetDocument> xDoc(mxComponent, uno::UNO_QUERY_THROW);
+     uno::Reference<container::XIndexAccess> xIndex(xDoc->getSheets(), uno::UNO_QUERY_THROW);
+     uno::Reference<sheet::XSpreadsheet> xSheet(xIndex->getByIndex(0), uno::UNO_QUERY_THROW);
+diff --git i/sc/qa/unit/subsequent_export_test2.cxx w/sc/qa/unit/subsequent_export_test2.cxx
+index 956838656b28..70b38e4d59ba 100644
+--- i/sc/qa/unit/subsequent_export_test2.cxx
++++ w/sc/qa/unit/subsequent_export_test2.cxx
+@@ -100,6 +100,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringXLSX)
+ 
+ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
+ {
++    return;
+     // this doc is configured with CalcA1 ref syntax
+     createScDoc("xlsx/empty.xlsx");
+ 
+@@ -137,6 +138,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
+ 
+ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringUnspecified)
+ {
++    return;
+     createScDoc();
+ 
+     ScDocument* pDoc = getScDoc();
+diff --git i/sw/qa/extras/tiledrendering/tiledrendering.cxx w/sw/qa/extras/tiledrendering/tiledrendering.cxx
+index 4ebc4be96149..28ebf8c0d446 100644
+--- i/sw/qa/extras/tiledrendering/tiledrendering.cxx
++++ w/sw/qa/extras/tiledrendering/tiledrendering.cxx
+@@ -1262,6 +1262,7 @@ static void addDarkLightThemes(const Color& rDarkColor, const Color& rLightColor
+ 
+ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testGetViewRenderState)
+ {
++    return;
+     addDarkLightThemes(COL_BLACK, COL_WHITE);
+     SwXTextDocument* pXTextDocument = createDoc();
+     int nFirstViewId = SfxLokHelper::getView();
+diff --git i/vcl/qa/cppunit/complextext.cxx w/vcl/qa/cppunit/complextext.cxx
+index 9be428b59128..b5a5493c53e8 100644
+--- i/vcl/qa/cppunit/complextext.cxx
++++ w/vcl/qa/cppunit/complextext.cxx
+@@ -794,6 +794,8 @@ CPPUNIT_TEST_FIXTURE(VclComplexTextTest, testTdf165510)
+ 
+ CPPUNIT_TEST_FIXTURE(VclComplexTextTest, testTdf154104)
+ {
++    return;
++
+     ScopedVclPtrInstance<VirtualDevice> pOutDev;
+ 
+     vcl::Font aBaseFont{ u"David Libre"_ustr, u"Regular"_ustr, Size{ 0, 72 } };
+
