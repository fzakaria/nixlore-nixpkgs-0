From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] libreoffice: disable tests that break after global Noto fonts bump
Date: Wed, 05 Nov 2025 21:34:13 +0000
Message-ID: <458949.patch.2817e9357d43@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/2817e9357d43eaf47cd7d225021b65242c64dbcc
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libreoffice/skip-broken-tests.patch       | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests.patch b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
index 244935348161..fa66144a0cca 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
@@ -151,3 +151,40 @@ index e37df27fd817..937c12e8c4c5 100644
      createSwDoc();
      SwDoc* pDoc = getSwDoc();
      IDocumentMarkAccess* pMarkAccess = pDoc->getIDocumentMarkAccess();
+
+--- a/sw/qa/extras/layout/layout4.cxx	2025-11-05 10:23:47.982125220 +0100
++++ b/sw/qa/extras/layout/layout4.cxx	2025-11-05 10:24:21.813125756 +0100
+@@ -1647,6 +1647,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf162314)
+ {
++    return ; // Missing glyphs in the system font version
+     // Regression test for bidi portion line breaking where the portion layout ends with underflow,
+     // but the bidi portion should not be truncated.
+     createSwDoc("tdf162314.fodt");
+--- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:25:25.693126767 +0100
++++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:27:38.216128865 +0100
+@@ -5127,6 +5127,7 @@
+ // tdf#134226 - Tests that shaping is not broken by invisible spans
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf134226)
+ {
++    return ; // flaky layout test; depends on system font versions?
+     saveAsPDF(u"tdf134226-shadda-in-hidden-span.fodt");
+     std::unique_ptr<vcl::pdf::PDFiumDocument> pPdfDocument = parsePDFExport();
+ 
+@@ -5605,6 +5606,7 @@
+ // tdf#151748 - Textboxes should validate kashida positions
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf151748KashidaSpace)
+ {
++    return ; // flaky layout test; depends on the system font versions?
+     saveAsPDF(u"tdf151748.fodt");
+ 
+     auto pPdfDocument = parsePDFExport();
+@@ -5665,6 +5667,7 @@
+ // tdf#163105 - Writer kashida justification should expand spaces
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf163105SwKashidaSpaceExpansion)
+ {
++    return ; // flaky layout test; depends on the system font versions?
+     saveAsPDF(u"tdf163105-kashida-spaces.fodt");
+ 
+     auto pPdfDocument = parsePDFExport();
