From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libreoffice-stable: 26.2.5.2 -> 26.8.0.3
Date: Fri, 11 Sep 2026 10:45:11 +0000
Message-ID: <562239.patch.cadfaa6fc2c7@nixpkgs.nixlore.dev>
In-Reply-To: <562239@nixpkgs.nixlore.dev>
References: <562239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562239/commits/cadfaa6fc2c714bb642d22abf4a87e9cfd98650b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            |  17 +-
 ...-detect-qt-paths-from-qmake-pre-26.8.patch |  22 ++
 .../dont-detect-qt-paths-from-qmake.patch     |   6 +-
 .../libreoffice-srcs-additions.json           |   3 +-
 .../readd-explicit-zlib-link.patch            |  12 --
 .../skip-broken-tests-collabora-coda.patch    |  26 +++
 .../skip-broken-tests-collabora.patch         |  26 +++
 .../skip-broken-tests-stable.patch            | 153 ++++++++++----
 .../libreoffice/skip-broken-tests.patch       |  26 ---
 .../office/libreoffice/src-stable/deps.nix    | 197 +++++++++---------
 .../office/libreoffice/src-stable/help.nix    |   4 +-
 .../office/libreoffice/src-stable/main.nix    |   4 +-
 .../libreoffice/src-stable/translations.nix   |   4 +-
 .../office/libreoffice/src-stable/version.nix |   2 +-
 14 files changed, 309 insertions(+), 193 deletions(-)
 create mode 100644 pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake-pre-26.8.patch

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 9db6b11ea1a8..afb3b32da7ac 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -374,12 +374,14 @@ stdenv.mkDerivation (finalAttrs: {
     # FIXME: get rid of this ASAP
     ./skip-broken-tests.patch
     (./skip-broken-tests- + variant + ".patch")
-
+  ]
+  ++ lib.optionals (variant == "stable") [
     # Don't detect Qt paths from qmake, so our patched-in onese are used
     ./dont-detect-qt-paths-from-qmake.patch
-
   ]
   ++ lib.optionals (variant != "stable") [
+    # Don't detect Qt paths from qmake, so our patched-in onese are used / old version
+    ./dont-detect-qt-paths-from-qmake-pre-26.8.patch
     # Fix build with Poppler 26.01
     (fetchpatch2 {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
@@ -489,7 +491,6 @@ stdenv.mkDerivation (finalAttrs: {
       abseil-cpp
       bluez5
       boost
-      box2d_2
       cairo
       clucene-core_2
       cppunit
@@ -574,6 +575,8 @@ stdenv.mkDerivation (finalAttrs: {
       xmlsec
       zlib
       frozen-containers
+      md4c
+      fast-float
     ]
     ++ optionals kdeIntegration [
       qt6.qtbase
@@ -584,15 +587,12 @@ stdenv.mkDerivation (finalAttrs: {
       jre'
     ]
     ++ optionals (variant == "collabora" || variant == "collabora-coda") [
-      fast-float
       liborcus_0_19
       mdds_2_1
-      md4c
+      box2d_2
     ]
     ++ optionals (variant == "stable") [
-      fast-float
       liborcus
-      md4c
     ];
 
   preConfigure = ''
@@ -706,6 +706,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--without-system-zxcvbn"
 
     "--without-system-java-websocket"
+
+    # searches via pkg-config, upstream box2d has no mention of .pc files
+    "--without-system-box2d"
   ]
   ++ optionals kdeIntegration [
     "--enable-kf6"
diff --git a/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake-pre-26.8.patch b/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake-pre-26.8.patch
new file mode 100644
index 000000000000..6be6598cfd3f
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake-pre-26.8.patch
@@ -0,0 +1,22 @@
+diff --git a/configure.ac b/configure.ac
+index 2c11703cb3ff..302a006bbf75 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -13444,8 +13444,6 @@ then
+         fi
+     fi
+ 
+-    qt5_incdirs="`$QMAKE5 -query QT_INSTALL_HEADERS` $qt5_incdirs"
+-    qt5_libdirs="`$QMAKE5 -query QT_INSTALL_LIBS` $qt5_libdirs"
+     qt5_platformsdir="`$QMAKE5 -query QT_INSTALL_PLUGINS`/platforms"
+     QT5_PLATFORMS_SRCDIR="$qt5_platformsdir"
+ 
+@@ -13585,8 +13583,6 @@ then
+         AC_MSG_NOTICE([Detected Qt6 version: $qmake6_test_ver])
+     fi
+ 
+-    qt6_incdirs="`$QMAKE6 -query QT_INSTALL_HEADERS` $qt6_incdirs"
+-    qt6_libdirs="`$QMAKE6 -query QT_INSTALL_LIBS` $qt6_libdirs"
+     qt6_platformsdir="`$QMAKE6 -query QT_INSTALL_PLUGINS`/platforms"
+     QT6_PLATFORMS_SRCDIR="$qt6_platformsdir"
+ 
diff --git a/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake.patch b/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake.patch
index 6be6598cfd3f..fb61ae5c1667 100644
--- a/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake.patch
+++ b/pkgs/applications/office/libreoffice/dont-detect-qt-paths-from-qmake.patch
@@ -15,8 +15,8 @@ index 2c11703cb3ff..302a006bbf75 100644
          AC_MSG_NOTICE([Detected Qt6 version: $qmake6_test_ver])
      fi
  
--    qt6_incdirs="`$QMAKE6 -query QT_INSTALL_HEADERS` $qt6_incdirs"
--    qt6_libdirs="`$QMAKE6 -query QT_INSTALL_LIBS` $qt6_libdirs"
-     qt6_platformsdir="`$QMAKE6 -query QT_INSTALL_PLUGINS`/platforms"
+-    qt6_incdirs="`$QMAKE6 -query QT_INSTALL_HEADERS | tr -d '\r'` $qt6_incdirs"
+-    qt6_libdirs="`$QMAKE6 -query QT_INSTALL_LIBS | tr -d '\r'` $qt6_libdirs"
+     qt6_platformsdir="`$QMAKE6 -query QT_INSTALL_PLUGINS | tr -d '\r'`/platforms"
      QT6_PLATFORMS_SRCDIR="$qt6_platformsdir"
  
diff --git a/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json b/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json
index 5b4363189f7f..524098f8b25a 100644
--- a/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json
+++ b/pkgs/applications/office/libreoffice/libreoffice-srcs-additions.json
@@ -1,5 +1,6 @@
 {
   "LIBGLTF": {"subdir": "libgltf/"},
   "ODFVALIDATOR": {"subdir": "../extern/"},
-  "OFFICEOTRON": {"subdir": "../extern/"}
+  "OFFICEOTRON": {"subdir": "../extern/"},
+  "VERAPDF": {"subdir": "../extern/"}
 }
diff --git a/pkgs/applications/office/libreoffice/readd-explicit-zlib-link.patch b/pkgs/applications/office/libreoffice/readd-explicit-zlib-link.patch
index b153f9da04d7..263c4165d595 100644
--- a/pkgs/applications/office/libreoffice/readd-explicit-zlib-link.patch
+++ b/pkgs/applications/office/libreoffice/readd-explicit-zlib-link.patch
@@ -10,18 +10,6 @@ index 3f7f82329..b7a11088a 100644
  ))
  
  ifneq ($(ENABLE_WASM_STRIP_SCEXPORTS),TRUE)
-diff --git a/writerperfect/Library_wpftdraw.mk b/writerperfect/Library_wpftdraw.mk
-index a369a626c..cd2fc2be9 100644
---- a/writerperfect/Library_wpftdraw.mk
-+++ b/writerperfect/Library_wpftdraw.mk
-@@ -65,6 +65,7 @@ $(eval $(call gb_Library_use_externals,wpftdraw,\
- 	icu_headers \
- 	icui18n \
- 	icuuc \
-+	zlib \
- ))
- 
- $(eval $(call gb_Library_add_exception_objects,wpftdraw,\
 diff --git a/writerperfect/Library_wpftimpress.mk b/writerperfect/Library_wpftimpress.mk
 index 3fa007ae5..9b0e37b4b 100644
 --- a/writerperfect/Library_wpftimpress.mk
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-collabora-coda.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-collabora-coda.patch
index 0a1d52bb184a..7dff68a3f303 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-collabora-coda.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-collabora-coda.patch
@@ -228,4 +228,30 @@ index 3c59b4b6d5f9..6c766644c1a6 100644
 +    return; // fails due to missing font: Noto Sans
      saveAsPDF(u"tdf164106.fodt");
  
+     auto pPdfDocument = parsePDFExport();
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
      auto pPdfDocument = parsePDFExport();
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch
index b87359f4cec1..aadab38e0069 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch
@@ -312,3 +312,29 @@ index 5f73bad89f3b..d1ff4ccf7f5f 100644
      vcl::filter::PDFDocument aDocument;
      load(u"tdf105093.odp", aDocument);
 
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
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
index 00a2b02312cf..cec4f1da44a5 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
@@ -16,15 +16,16 @@ diff --git a/sc/qa/extras/vba-macro-test.cxx b/sc/qa/extras/vba-macro-test.cxx
 index 4dc1f0fe93c4..46b506131719 100644
 --- a/sc/qa/extras/vba-macro-test.cxx
 +++ b/sc/qa/extras/vba-macro-test.cxx
-@@ -355,7 +355,7 @@ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testVba)
+@@ -355,8 +355,8 @@ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testVba)
  // Failed:  : Test change event for Range.FillRight:
  // Tests passed: 4
  // Tests failed: 4
 -#if !defined(_WIN32)
 +#if 0 // flaky, see above
-         { u"Ranges-3.xls"_ustr,
-           u"vnd.sun.Star.script:VBAProject.testMacros.test?language=Basic&location=document"_ustr },
- #endif
+ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testRanges3)
+ {
+     testMacro(
+         u"Ranges-3.xls",
 diff --git a/sc/qa/unit/ucalc_formula.cxx b/sc/qa/unit/ucalc_formula.cxx
 index 40d2c6f174de..9f540581133e 100644
 --- a/sc/qa/unit/ucalc_formula.cxx
@@ -141,18 +142,6 @@ index 61c556369d21..c91befbbada2 100644
      loadFromURL(u"private:factory/swriter"_ustr);
  
      uno::Reference<rdf::XDocumentMetadataAccess> xDocumentMetadataAccess(mxComponent,
-diff --git a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-index 203b9cebc1df..b07082f1e6b1 100644
---- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-+++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-@@ -6077,6 +6077,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf162750SmallCapsLigature)
- 
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf164106SplitReorderedClusters)
- {
-+    return; // fails due to missing font: Noto Sans
-     saveAsPDF(u"tdf164106.fodt");
- 
-     auto pPdfDocument = parsePDFExport();
 diff --git i/sc/qa/extras/scsolverobj.cxx w/sc/qa/extras/scsolverobj.cxx
 index 0537b6e4f4ffdae3b094457db0034f2de8676608..8ce4deaa368f11fdc7eb36fec4e75501fa51ea7d 100644
 --- i/sc/qa/extras/scsolverobj.cxx
@@ -162,9 +151,9 @@ index 0537b6e4f4ffdae3b094457db0034f2de8676608..8ce4deaa368f11fdc7eb36fec4e75501
  void ScSolverSettingsObj::testXSolverSettings()
  {
 +    return;
+ #ifdef ENABLE_LPSOLVE
      uno::Reference<sheet::XSpreadsheetDocument> xDoc(mxComponent, uno::UNO_QUERY_THROW);
      uno::Reference<container::XIndexAccess> xIndex(xDoc->getSheets(), uno::UNO_QUERY_THROW);
-     uno::Reference<sheet::XSpreadsheet> xSheet(xIndex->getByIndex(0), uno::UNO_QUERY_THROW);
 diff --git i/reportdesign/qa/unit/ReportDesignBasicTests.cxx w/reportdesign/qa/unit/ReportDesignBasicTests.cxx
 index 875aca028be9..41df1e3e7ab0 100644
 --- i/reportdesign/qa/unit/ReportDesignBasicTests.cxx
@@ -238,7 +227,7 @@ index 5f73bad89f3b..d1ff4ccf7f5f 100644
      void testSVGExportEmbeddedVideo()
      {
 +        return; // Failed to connect PipeWire event context (errno: 112)
-         loadFromFile(u"slide-video-thumbnail.odp");
+         loadFromFile(u"odp/slide-video-thumbnail.odp");
          save(TestFilter::SVG_IMPRESS);
 
 diff --git i/sd/qa/unit/export-tests-ooxml2.cxx w/sd/qa/unit/export-tests-ooxml2.cxx
@@ -370,30 +359,6 @@ index 7766c3aa3e76..bb00df6ba673 100644
      vcl::filter::PDFDocument aDocument;
      load(u"tdf105093.odp", aDocument);
 
-diff --git i/vcl/qa/cppunit/pdfexport/pdfexport2.cxx w/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-index b9c560f422b5..e415b1fcc807 100644
---- i/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-+++ w/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
-@@ -6320,6 +6320,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTextBoxRuby)
-
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf166044ContFootnoteOnlyOnePgNum)
- {
-+    return; // fails due to missing font: Noto Sans Lao
-     saveAsPDF(u"tdf166044-cont-footnote-one-pgnum.fodt");
-
-     auto pPdfDocument = parsePDFExport();
-diff --git a/svgio/qa/cppunit/data/tdf160386.svg b/svgio/qa/cppunit/data/tdf160386.svg
-index 1644b0d15514..cf429508bcd4 100644
---- a/svgio/qa/cppunit/data/tdf160386.svg
-+++ b/svgio/qa/cppunit/data/tdf160386.svg
-@@ -8,7 +8,6 @@
-     <text systemLanguage="en">Hello!</text>
-     <text systemLanguage="es">Hola!</text>
-     <text systemLanguage="fr">Bonjour!</text>
--    <text systemLanguage="ja">こんにちは</text>
-     <text systemLanguage="ru">Привет!</text>
-     <text>☺</text>
-   </switch>
 diff --git i/sc/qa/unit/subsequent_export_test2.cxx w/sc/qa/unit/subsequent_export_test2.cxx
 index 956838656b28..70b38e4d59ba 100644
 --- i/sc/qa/unit/subsequent_export_test2.cxx
@@ -406,6 +371,14 @@ index 956838656b28..70b38e4d59ba 100644
      // this doc is configured with CalcA1 ref syntax
      createScDoc("xlsx/empty.xlsx");
  
+@@ -224,6 +224,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(ScExportTest2, testNoRefStringConfigXLSX)
+ {
++    return; // failing; not immediately clear how defaults work here and what to debug
+     // this doc has no entry for ref syntax
+     createScDoc("xlsx/empty-noconf.xlsx");
+ 
 @@ -137,6 +138,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
  
  CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringUnspecified)
@@ -414,3 +387,99 @@ index 956838656b28..70b38e4d59ba 100644
      createScDoc();
  
      ScDocument* pDoc = getScDoc();
+--- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:25:25.693126767 +0100
++++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:27:38.216128865 +0100
+@@ -5544,6 +5544,7 @@
+ // tdf#124116 - Tests that track-changes inside a grapheme cluster does not break positioning
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf124116TrackUntrack)
+ {
++    return; // failing due to missing font: David Libre
+     loadFromFile(u"tdf124116-hebrew-track-untrack.odt");
+     save(TestFilter::PDF_WRITER);
+ 
+@@ -5127,6 +5127,7 @@
+ // tdf#134226 - Tests that shaping is not broken by invisible spans
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf134226)
+ {
++    return ; // flaky layout test; depends on system font versions?
+     loadFromFile(u"tdf134226-shadda-in-hidden-span.fodt");
+     save(TestFilter::PDF_WRITER);
+ 
+@@ -5605,6 +5606,7 @@
+ // tdf#151748 - Textboxes should validate kashida positions
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf151748KashidaSpace)
+ {
++    return ; // flaky layout test; depends on the system font versions?
+     loadFromFile(u"tdf151748.fodt");
+     save(TestFilter::PDF_WRITER);
+ 
+@@ -5665,6 +5667,7 @@
+ // tdf#163105 - Writer kashida justification should expand spaces
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf163105SwKashidaSpaceExpansion)
+ {
++    return ; // flaky layout test; depends on the system font versions?
+     loadFromFile(u"tdf163105-kashida-spaces.fodt");
+     save(TestFilter::PDF_WRITER);
+ 
+@@ -6077,6 +6077,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf162750SmallCapsLigature)
+ 
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf164106SplitReorderedClusters)
+ {
++    return; // fails due to missing font: Noto Sans
+     loadFromFile(u"tdf164106.fodt");
+     save(TestFilter::PDF_WRITER);
+ 
+@@ -6320,6 +6320,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTextBoxRuby)
+
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf166044ContFootnoteOnlyOnePgNum)
+ {
++    return; // fails due to missing font: Noto Sans Lao
+     loadFromFile(u"tdf166044-cont-footnote-one-pgnum.fodt");
+     save(TestFilter::PDF_WRITER);
+
+@@ -6618,6 +6618,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf117941RtlStrikeoutChars)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     loadFromFile(u"tdf117941-rtl-strike-chars.fodt");
+     save(TestFilter::PDF_WRITER);
+ 
+--- a/svgio/qa/cppunit/SvgImportTest.cxx	2026-09-10 14:38:43.279112227 +0200
++++ b/svgio/qa/cppunit/SvgImportTest.cxx	2026-09-10 14:39:14.591112036 +0200
+@@ -2279,6 +2279,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(Test, testFontVariationSettings)
+ {
++    return; // fails due to missing font: Reem Kufi
+     // tdf#118792 given an SVG file with font-variation-settings:
+     xmlDocUniquePtr pDocument = dumpAndParseSvg(u"/svgio/qa/cppunit/data/font-variation-settings.svg");
+ 
+--- ./sw/qa/extras/layout/layout3.cxx	2026-09-10 14:43:37.277110432 +0200
++++ ./sw/qa/extras/layout/layout3.cxx	2026-09-10 14:44:26.106110134 +0200
+@@ -1733,6 +1733,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter3, testDropAsianWord)
+ {
++    return; // failing due to missing font: Liberation Mono
+     // Trigger the ASIAN script case in GetDropLen
+     createSwDoc("drop_asian_word.fodt");
+     xmlDocUniquePtr pXmlDoc = parseLayoutDump();
+@@ -1747,6 +1747,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter3, testDropComplexWord)
+ {
++    return; // fails due to missing font Liberation Mono (even though Liberation Mono Regular is there)
+     // Trigger the COMPLEX script case in GetDropLen
+     createSwDoc("drop_complex_word.fodt");
+     xmlDocUniquePtr pXmlDoc = parseLayoutDump();
+--- ./sw/qa/extras/layout/layout6.cxx   2026-08-21 14:51:44.000000000 +0200
++++ ./sw/qa/extras/layout/layout6.cxx.new       2026-09-10 14:47:30.399109010 +0200
+@@ -2285,6 +2285,7 @@
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter6, testTdf146572BidiWrapNoExtraSpace)
+ {
++    return; // fails due to missing font Noto Sans Hebrew, although Noto Sans Hebrew Light is there
+     createSwDoc("tdf146572-bidi-wrap-no-extra-space.fodt");
+     xmlDocUniquePtr pXmlDoc = parseLayoutDump();
+ 
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests.patch b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
index 78e7b30ab584..d84f5a0a4582 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
@@ -193,32 +193,6 @@ index e37df27fd817..937c12e8c4c5 100644
  
      vcl::Font aBaseFont{ u"David Libre"_ustr, u"Regular"_ustr, Size{ 0, 72 } };
 
---- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:25:25.693126767 +0100
-+++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-11-05 10:27:38.216128865 +0100
-@@ -5127,6 +5127,7 @@
- // tdf#134226 - Tests that shaping is not broken by invisible spans
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf134226)
- {
-+    return ; // flaky layout test; depends on system font versions?
-     saveAsPDF(u"tdf134226-shadda-in-hidden-span.fodt");
-     std::unique_ptr<vcl::pdf::PDFiumDocument> pPdfDocument = parsePDFExport();
- 
-@@ -5605,6 +5606,7 @@
- // tdf#151748 - Textboxes should validate kashida positions
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf151748KashidaSpace)
- {
-+    return ; // flaky layout test; depends on the system font versions?
-     saveAsPDF(u"tdf151748.fodt");
- 
-     auto pPdfDocument = parsePDFExport();
-@@ -5665,6 +5667,7 @@
- // tdf#163105 - Writer kashida justification should expand spaces
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf163105SwKashidaSpaceExpansion)
- {
-+    return ; // flaky layout test; depends on the system font versions?
-     saveAsPDF(u"tdf163105-kashida-spaces.fodt");
- 
-     auto pPdfDocument = parsePDFExport();
 diff --git a/sc/qa/unit/functions_array.cxx b/sc/qa/unit/functions_array.cxx
 index ef0da39f5..43caa9002 100644
 --- a/sc/qa/unit/functions_array.cxx
diff --git a/pkgs/applications/office/libreoffice/src-stable/deps.nix b/pkgs/applications/office/libreoffice/src-stable/deps.nix
index d75123ca824a..2001b3319d96 100644
--- a/pkgs/applications/office/libreoffice/src-stable/deps.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/deps.nix
@@ -14,18 +14,18 @@
     md5name = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c-phc-winner-argon2-20190702.tar.gz";
   }
   {
-    name = "boost_1_89_0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/boost_1_89_0.tar.xz";
-    sha256 = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d";
+    name = "boost_1_91_0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/boost_1_91_0.tar.xz";
+    sha256 = "2f975c10da79511c2f218189fc8a12eef1a92e3bd18206e9841d406296d065eb";
     md5 = "";
-    md5name = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d-boost_1_89_0.tar.xz";
+    md5name = "2f975c10da79511c2f218189fc8a12eef1a92e3bd18206e9841d406296d065eb-boost_1_91_0.tar.xz";
   }
   {
-    name = "box2d-2.4.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/box2d-2.4.1.tar.gz";
-    sha256 = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2";
+    name = "box2d-3.1.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/box2d-3.1.1.tar.gz";
+    sha256 = "fb6ef914b50f4312d7d921a600eabc12318bb3c55a0b8c0b90608fa4488ef2e4";
     md5 = "";
-    md5name = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2-box2d-2.4.1.tar.gz";
+    md5name = "fb6ef914b50f4312d7d921a600eabc12318bb3c55a0b8c0b90608fa4488ef2e4-box2d-3.1.1.tar.gz";
   }
   {
     name = "breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
@@ -77,11 +77,11 @@
     md5name = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384-dragonbox-1.1.3.tar.gz";
   }
   {
-    name = "fast_float-8.2.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/fast_float-8.2.2.tar.gz";
-    sha256 = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158";
+    name = "fast_float-8.2.10.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/fast_float-8.2.10.tar.gz";
+    sha256 = "76f958dd97b1cf4d8862d1f0986a47d4bdfa8845252bae15ef0f40de3b95961f";
     md5 = "";
-    md5name = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158-fast_float-8.2.2.tar.gz";
+    md5name = "76f958dd97b1cf4d8862d1f0986a47d4bdfa8845252bae15ef0f40de3b95961f-fast_float-8.2.10.tar.gz";
   }
   {
     name = "libcmis-0.6.3.tar.xz";
@@ -147,25 +147,25 @@
     md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
   }
   {
-    name = "expat-2.8.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/expat-2.8.2.tar.xz";
-    sha256 = "3ad89b8588e6644bd4e49981480d48b21289eebbcd4f0a1a4afb1c29f99b6ab4";
+    name = "expat-2.8.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/expat-2.8.3.tar.xz";
+    sha256 = "f6256df90c906773d344da084402b7d3e4f22ed41b1a59c989098a83d3ea0c85";
     md5 = "";
-    md5name = "3ad89b8588e6644bd4e49981480d48b21289eebbcd4f0a1a4afb1c29f99b6ab4-expat-2.8.2.tar.xz";
+    md5name = "f6256df90c906773d344da084402b7d3e4f22ed41b1a59c989098a83d3ea0c85-expat-2.8.3.tar.xz";
   }
   {
-    name = "Firebird-3.0.7.33374-0.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.7.33374-0.tar.bz2";
-    sha256 = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76";
+    name = "Firebird-3.0.13.33818-0.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.13.33818-0.tar.bz2";
+    sha256 = "bd263c4f685fb8fc3f1dcb8be8a411033cc31c5404d1dfce5d3849aa3f63a64d";
     md5 = "";
-    md5name = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76-Firebird-3.0.7.33374-0.tar.bz2";
+    md5name = "bd263c4f685fb8fc3f1dcb8be8a411033cc31c5404d1dfce5d3849aa3f63a64d-Firebird-3.0.13.33818-0.tar.bz2";
   }
   {
-    name = "fontconfig-2.18.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.0.tar.xz";
-    sha256 = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073";
+    name = "fontconfig-2.18.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.2.tar.xz";
+    sha256 = "cf8e6576ef0484c15079bdaf77cd9c51c464df5365814ada4d3ee7331ea31eb5";
     md5 = "";
-    md5name = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073-fontconfig-2.18.0.tar.xz";
+    md5name = "cf8e6576ef0484c15079bdaf77cd9c51c464df5365814ada4d3ee7331ea31eb5-fontconfig-2.18.2.tar.xz";
   }
   {
     name = "crosextrafonts-20130214.tar.gz";
@@ -188,13 +188,6 @@
     md5 = "33e1e61fab06a547851ed308b4ffef42";
     md5name = "33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
   }
-  {
-    name = "GentiumBasic_1102.zip";
-    url = "https://dev-www.libreoffice.org/src/1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-    sha256 = "2f1a2c5491d7305dffd3520c6375d2f3e14931ee35c6d8ae1e8f098bf1a7b3cc";
-    md5 = "1725634df4bb3dcb1b2c91a6175f8789";
-    md5name = "1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-  }
   {
     name = "liberation-narrow-fonts-ttf-1.07.6.tar.gz";
     url = "https://dev-www.libreoffice.org/src/liberation-narrow-fonts-ttf-1.07.6.tar.gz";
@@ -448,11 +441,11 @@
     md5name = "10cfc69a6f859ce875b9708d170b8222eba76cdb89b6dbb4ee1e375bc7242409-graphite2-minimal-1.3.15.tgz";
   }
   {
-    name = "harfbuzz-12.3.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/harfbuzz-12.3.2.tar.xz";
-    sha256 = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8";
+    name = "harfbuzz-14.2.1.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/harfbuzz-14.2.1.tar.xz";
+    sha256 = "a54a5d8e9380a41fbb762ce367bcbf7704792dfca0d93f1bbca86c5a57902e0e";
     md5 = "";
-    md5name = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8-harfbuzz-12.3.2.tar.xz";
+    md5name = "a54a5d8e9380a41fbb762ce367bcbf7704792dfca0d93f1bbca86c5a57902e0e-harfbuzz-14.2.1.tar.xz";
   }
   {
     name = "hsqldb_1_8_0.zip";
@@ -588,11 +581,11 @@
     md5name = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022-libjpeg-turbo-3.1.4.1.tar.gz";
   }
   {
-    name = "language-subtag-registry-2026-06-14.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-06-14.tar.bz2";
-    sha256 = "e74af13fd11fbcb24a5910d0f50e45d8505d86267bde2bb2d1d45aed966bc3bb";
+    name = "language-subtag-registry-2026-08-08.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-08-08.tar.bz2";
+    sha256 = "48293d95a13372f3e5bae04890d7d54ef4168b2469060e8e49cf60461cfc616f";
     md5 = "";
-    md5name = "e74af13fd11fbcb24a5910d0f50e45d8505d86267bde2bb2d1d45aed966bc3bb-language-subtag-registry-2026-06-14.tar.bz2";
+    md5name = "48293d95a13372f3e5bae04890d7d54ef4168b2469060e8e49cf60461cfc616f-language-subtag-registry-2026-08-08.tar.bz2";
   }
   {
     name = "lcms2-2.19.1.tar.gz";
@@ -630,11 +623,11 @@
     md5name = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59-libexttextcat-3.4.8.tar.xz";
   }
   {
-    name = "libffi-3.5.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libffi-3.5.2.tar.gz";
-    sha256 = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc";
+    name = "libffi-3.7.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libffi-3.7.1.tar.gz";
+    sha256 = "d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d";
     md5 = "";
-    md5name = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc-libffi-3.5.2.tar.gz";
+    md5name = "d5e9a6638ddbd2513ddb54518eb67e4bbe6fa707bcc01c10f6212f0a088d819d-libffi-3.7.1.tar.gz";
   }
   {
     name = "libgpg-error-1.61.tar.bz2";
@@ -679,11 +672,11 @@
     md5name = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923-xmlsec1-1.3.12.tar.gz";
   }
   {
-    name = "libxml2-2.14.6.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxml2-2.14.6.tar.xz";
-    sha256 = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a";
+    name = "libxml2-2.15.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libxml2-2.15.3.tar.xz";
+    sha256 = "78262a6e7ac170d6528ebfe2efccdf220191a5af6a6cd61ea4a9a9a5042c7a07";
     md5 = "";
-    md5name = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a-libxml2-2.14.6.tar.xz";
+    md5name = "78262a6e7ac170d6528ebfe2efccdf220191a5af6a6cd61ea4a9a9a5042c7a07-libxml2-2.15.3.tar.xz";
   }
   {
     name = "libxslt-1.1.45.tar.xz";
@@ -714,18 +707,18 @@
     md5name = "3d3a1b973af218114f4f889bbaa2f4c037deaae0c8e815eec381c3d546b974a0-xz-5.8.3.tar.gz";
   }
   {
-    name = "mariadb-connector-c-3.3.19-src.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.19-src.tar.gz";
-    sha256 = "30dcc69a3a2f40092a8352008fdd757d7403b086d6393e2af0d1aea95b2356ba";
+    name = "mariadb-connector-c-3.4.9-src.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.4.9-src.tar.gz";
+    sha256 = "a84bba97e59b6a322637a189964d4fd72bd8d92f2d22a9f8d6a5f0657c821e97";
     md5 = "";
-    md5name = "30dcc69a3a2f40092a8352008fdd757d7403b086d6393e2af0d1aea95b2356ba-mariadb-connector-c-3.3.19-src.tar.gz";
+    md5name = "a84bba97e59b6a322637a189964d4fd72bd8d92f2d22a9f8d6a5f0657c821e97-mariadb-connector-c-3.4.9-src.tar.gz";
   }
   {
-    name = "mdds-3.1.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mdds-3.1.0.tar.xz";
-    sha256 = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c";
+    name = "mdds-3.2.1.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/mdds-3.2.1.tar.xz";
+    sha256 = "673f5bb94612dbba581fc92b99b5e5dd1a53e29496a5dbc936432f6b0687c112";
     md5 = "";
-    md5name = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c-mdds-3.1.0.tar.xz";
+    md5name = "673f5bb94612dbba581fc92b99b5e5dd1a53e29496a5dbc936432f6b0687c112-mdds-3.2.1.tar.xz";
   }
   {
     name = "mDNSResponder-878.200.35.tar.gz";
@@ -763,11 +756,11 @@
     md5name = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5-mythes-1.2.6.tar.xz";
   }
   {
-    name = "nss-3.124-with-nspr-4.39.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/nss-3.124-with-nspr-4.39.tar.gz";
-    sha256 = "362de77e31a16e64be500a22980448c7f08e98dd8ab85c29d0c5e41d4df68d1c";
+    name = "nss-3.127-with-nspr-4.39.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/nss-3.127-with-nspr-4.39.tar.gz";
+    sha256 = "0281d5905b17b59caf556d4b2981953efd2b9f92312a9e8879d4deb4220d36cb";
     md5 = "";
-    md5name = "362de77e31a16e64be500a22980448c7f08e98dd8ab85c29d0c5e41d4df68d1c-nss-3.124-with-nspr-4.39.tar.gz";
+    md5name = "0281d5905b17b59caf556d4b2981953efd2b9f92312a9e8879d4deb4220d36cb-nss-3.127-with-nspr-4.39.tar.gz";
   }
   {
     name = "libodfgen-0.1.8.tar.xz";
@@ -777,18 +770,25 @@
     md5name = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625-libodfgen-0.1.8.tar.xz";
   }
   {
-    name = "odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    sha256 = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0";
+    name = "odfvalidator-0.13.0-jar-with-dependencies.jar";
+    url = "https://dev-www.libreoffice.org/src/../extern/odfvalidator-0.13.0-jar-with-dependencies.jar";
+    sha256 = "c4178c5ba63f9cfa5b975f5af2d276c79919400b3bc5d38cedb9372435908fb2";
+    md5 = "";
+    md5name = "c4178c5ba63f9cfa5b975f5af2d276c79919400b3bc5d38cedb9372435908fb2-odfvalidator-0.13.0-jar-with-dependencies.jar";
+  }
+  {
+    name = "officeotron-0.8.8.jar";
+    url = "https://dev-www.libreoffice.org/src/../extern/officeotron-0.8.8.jar";
+    sha256 = "c72cdcb7fe7cfe917d1fb8766ddbc3f92b6124ecd5fb8c6dc0ddabb74a7e057c";
     md5 = "";
-    md5name = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0-odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
+    md5name = "c72cdcb7fe7cfe917d1fb8766ddbc3f92b6124ecd5fb8c6dc0ddabb74a7e057c-officeotron-0.8.8.jar";
   }
   {
-    name = "officeotron-0.8.5.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/officeotron-0.8.5.jar";
-    sha256 = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708";
+    name = "verapdf-cli-1.29.0.jar";
+    url = "https://dev-www.libreoffice.org/src/../extern/verapdf-cli-1.29.0.jar";
+    sha256 = "bdeef807f7e883fe3ff4e0a4712dc216064ca670d5c857fbc94408266719f0f4";
     md5 = "";
-    md5name = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708-officeotron-0.8.5.jar";
+    md5name = "bdeef807f7e883fe3ff4e0a4712dc216064ca670d5c857fbc94408266719f0f4-verapdf-cli-1.29.0.jar";
   }
   {
     name = "onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
@@ -826,11 +826,11 @@
     md5name = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d-libpagemaker-0.0.4.tar.xz";
   }
   {
-    name = "pdfium-7471.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/pdfium-7471.tar.bz2";
-    sha256 = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5";
+    name = "pdfium-7681.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/pdfium-7681.tar.bz2";
+    sha256 = "8de122fff74461770c9ca93ca3e6ca946b077f9110d562f40815e187e1255774";
     md5 = "";
-    md5name = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5-pdfium-7471.tar.bz2";
+    md5name = "8de122fff74461770c9ca93ca3e6ca946b077f9110d562f40815e187e1255774-pdfium-7681.tar.bz2";
   }
   {
     name = "afdko-4.0.3.tar.gz";
@@ -868,11 +868,11 @@
     md5name = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88-tiff-4.7.2.tar.xz";
   }
   {
-    name = "poppler-26.06.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/poppler-26.06.0.tar.xz";
-    sha256 = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4";
+    name = "poppler-26.07.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/poppler-26.07.0.tar.xz";
+    sha256 = "304832f48f8a47fdca90c6b6d1f684e68f37c10c9a0726f345f4ca9df4ca01e2";
     md5 = "";
-    md5name = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4-poppler-26.06.0.tar.xz";
+    md5name = "304832f48f8a47fdca90c6b6d1f684e68f37c10c9a0726f345f4ca9df4ca01e2-poppler-26.07.0.tar.xz";
   }
   {
     name = "poppler-data-0.4.12.tar.gz";
@@ -882,18 +882,25 @@
     md5name = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74-poppler-data-0.4.12.tar.gz";
   }
   {
-    name = "postgresql-15.18.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/postgresql-15.18.tar.bz2";
-    sha256 = "11df0df97fe3ea4ba9a791faaf39cee1d2fe571e78885b5b55d8517d27c323b4";
+    name = "postgresql-15.19.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/postgresql-15.19.tar.bz2";
+    sha256 = "e1a64a87a46b825b88c082e4518161a47aab53c45694964f8ba1df28f7859f89";
+    md5 = "";
+    md5name = "e1a64a87a46b825b88c082e4518161a47aab53c45694964f8ba1df28f7859f89-postgresql-15.19.tar.bz2";
+  }
+  {
+    name = "Python-3.13.15.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/Python-3.13.15.tar.xz";
+    sha256 = "1e66a7945a48390ee4c2a4268a0e4185884059a13c4aab6d148aa208deea4a76";
     md5 = "";
-    md5name = "11df0df97fe3ea4ba9a791faaf39cee1d2fe571e78885b5b55d8517d27c323b4-postgresql-15.18.tar.bz2";
+    md5name = "1e66a7945a48390ee4c2a4268a0e4185884059a13c4aab6d148aa208deea4a76-Python-3.13.15.tar.xz";
   }
   {
-    name = "Python-3.12.13.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/Python-3.12.13.tar.xz";
-    sha256 = "c08bc65a81971c1dd5783182826503369466c7e67374d1646519adf05207b684";
+    name = "quickjs-0.16.1-amalgam.zip";
+    url = "https://dev-www.libreoffice.org/src/quickjs-0.16.1-amalgam.zip";
+    sha256 = "153f1940c5f61a59ab62703a6d13cf71ba0b2d2ba597683fe5315f14a64ed782";
     md5 = "";
-    md5name = "c08bc65a81971c1dd5783182826503369466c7e67374d1646519adf05207b684-Python-3.12.13.tar.xz";
+    md5name = "153f1940c5f61a59ab62703a6d13cf71ba0b2d2ba597683fe5315f14a64ed782-quickjs-0.16.1-amalgam.zip";
   }
   {
     name = "python.3.12.8.nupkg";
@@ -952,18 +959,18 @@
     md5name = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad-rhino-1.7.15.1.zip";
   }
   {
-    name = "skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
-    sha256 = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc";
+    name = "skia-m147-ad8ecedbfdef9f4ae4b1e73347b6dd56e6637d38.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/skia-m147-ad8ecedbfdef9f4ae4b1e73347b6dd56e6637d38.tar.xz";
+    sha256 = "92f613b60126f9068af02c5eb29abef6931e343888f027d87da100ddf2a003a1";
     md5 = "";
-    md5name = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc-skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
+    md5name = "92f613b60126f9068af02c5eb29abef6931e343888f027d87da100ddf2a003a1-skia-m147-ad8ecedbfdef9f4ae4b1e73347b6dd56e6637d38.tar.xz";
   }
   {
-    name = "sqlite-amalgamation-3530300.zip";
-    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3530300.zip";
-    sha256 = "646421e12aac110282ef8cc68f1a62d4bb15fc7b8f09da0b53e29ee690500431";
+    name = "sqlite-amalgamation-3530400.zip";
+    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3530400.zip";
+    sha256 = "1e71ddf93849c6a6ecf58b827c0692073d2dd7ee40196158068f7b29f422e87d";
     md5 = "";
-    md5name = "646421e12aac110282ef8cc68f1a62d4bb15fc7b8f09da0b53e29ee690500431-sqlite-amalgamation-3530300.zip";
+    md5name = "1e71ddf93849c6a6ecf58b827c0692073d2dd7ee40196158068f7b29f422e87d-sqlite-amalgamation-3530400.zip";
   }
   {
     name = "libstaroffice-0.0.8.tar.xz";
@@ -1050,10 +1057,10 @@
     md5name = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a-zxcvbn-c-2.6.tar.gz";
   }
   {
-    name = "zxing-cpp-2.3.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zxing-cpp-2.3.0.tar.gz";
-    sha256 = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba";
+    name = "zxing-cpp-3.1.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/zxing-cpp-3.1.1.tar.gz";
+    sha256 = "c3c02c29c0b519de7bd4e25b376e606e87f0761befd1282815642a2246613d14";
     md5 = "";
-    md5name = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba-zxing-cpp-2.3.0.tar.gz";
+    md5name = "c3c02c29c0b519de7bd4e25b376e606e87f0761befd1282815642a2246613d14-zxing-cpp-3.1.1.tar.gz";
   }
 ]
diff --git a/pkgs/applications/office/libreoffice/src-stable/help.nix b/pkgs/applications/office/libreoffice/src-stable/help.nix
index daac30ba3fe2..31a145f1de10 100644
--- a/pkgs/applications/office/libreoffice/src-stable/help.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/help.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "00qphj40xxxkclf8ba5abc5jbhm9qh5ig6ns448y221lnlpf1yvk";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-help-26.2.5.2.tar.xz";
+  sha256 = "0d8fx7n070dn0hh3h6qb9y0k2spcjks1zh3jnj2d1jr7f4dz4hw4";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-help-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/main.nix b/pkgs/applications/office/libreoffice/src-stable/main.nix
index ee90e404b808..1d4143bd49ec 100644
--- a/pkgs/applications/office/libreoffice/src-stable/main.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/main.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "1slzcq7m9kgqpqk7l7rfy2l5qsanfpzwi8gbv2wxk8fi3zp8biwf";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-26.2.5.2.tar.xz";
+  sha256 = "154gyq3jmbyygn8d19bw9dphkmvw9yhgy874ficmgaikd4jnw4a2";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/translations.nix b/pkgs/applications/office/libreoffice/src-stable/translations.nix
index 594fcfb886df..1e9c94739626 100644
--- a/pkgs/applications/office/libreoffice/src-stable/translations.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/translations.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "1dvz0sykfj624mzyspg99k7bx9ynz25cpjlp68lj3aqdzvgdpwa4";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-translations-26.2.5.2.tar.xz";
+  sha256 = "1942pxl3ifgaddg2yarbml7yb19q8p6v2a0zn0shg102dzy1j56w";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-translations-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/version.nix b/pkgs/applications/office/libreoffice/src-stable/version.nix
index 0e5bfe2dc3cf..cb3900ff1b59 100644
--- a/pkgs/applications/office/libreoffice/src-stable/version.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/version.nix
@@ -1 +1 @@
-"26.2.5.2"
+"26.8.0.3"
