From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: 26.2.1.2, 25.8.5.2 -> 26.2.5.2
Date: Tue, 11 Aug 2026 01:30:41 +0000
Message-ID: <551328.patch.38552f4113ff@nixpkgs.nixlore.dev>
In-Reply-To: <551328@nixpkgs.nixlore.dev>
References: <551328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551328/commits/38552f4113ffe567d2a16d8d2a6407d6b42a7ee7
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace libfreoffice-fresh and libreoffice-still with libreoffice-stable, following upstream
---
 doc/release-notes/rl-2611.section.md          |    2 +
 .../office/libreoffice/default.nix            |   48 +-
 .../libreoffice/skip-broken-tests-fresh.patch |  416 -------
 .../skip-broken-tests-stable.patch            |  416 +++++++
 .../libreoffice/skip-broken-tests-still.patch |  253 ----
 .../office/libreoffice/src-fresh/deps.nix     | 1059 -----------------
 .../office/libreoffice/src-fresh/help.nix     |    5 -
 .../office/libreoffice/src-fresh/main.nix     |    5 -
 .../libreoffice/src-fresh/translations.nix    |    5 -
 .../office/libreoffice/src-fresh/version.nix  |    1 -
 .../office/libreoffice/src-stable/deps.nix    | 1059 +++++++++++++++++
 .../office/libreoffice/src-stable/help.nix    |    5 +
 .../office/libreoffice/src-stable/main.nix    |    5 +
 .../libreoffice/src-stable/translations.nix   |    5 +
 .../office/libreoffice/src-stable/version.nix |    1 +
 .../office/libreoffice/src-still/deps.nix     | 1017 ----------------
 .../office/libreoffice/src-still/help.nix     |    5 -
 .../office/libreoffice/src-still/main.nix     |    5 -
 .../libreoffice/src-still/translations.nix    |    5 -
 .../office/libreoffice/src-still/version.nix  |    1 -
 .../applications/office/libreoffice/update.sh |   18 +-
 .../office/libreoffice/wrapper.nix            |    5 +
 pkgs/top-level/aliases.nix                    |   10 +
 pkgs/top-level/all-packages.nix               |   35 +-
 24 files changed, 1537 insertions(+), 2849 deletions(-)
 delete mode 100644 pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
 create mode 100644 pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
 delete mode 100644 pkgs/applications/office/libreoffice/skip-broken-tests-still.patch
 delete mode 100644 pkgs/applications/office/libreoffice/src-fresh/deps.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-fresh/help.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-fresh/main.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-fresh/translations.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-fresh/version.nix
 create mode 100644 pkgs/applications/office/libreoffice/src-stable/deps.nix
 create mode 100644 pkgs/applications/office/libreoffice/src-stable/help.nix
 create mode 100644 pkgs/applications/office/libreoffice/src-stable/main.nix
 create mode 100644 pkgs/applications/office/libreoffice/src-stable/translations.nix
 create mode 100644 pkgs/applications/office/libreoffice/src-stable/version.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-still/deps.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-still/help.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-still/main.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-still/translations.nix
 delete mode 100644 pkgs/applications/office/libreoffice/src-still/version.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 33cdf427dd32..e4bbe488d022 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -99,6 +99,8 @@
 
 - `pdns` has been updated from `5.0.x` to `5.1.x`. Please be sure to review the [Upgrade Notes](https://doc.powerdns.com/authoritative/upgrading.html#to-5-1-0) before upgrading. Namely LUA record updates are no longer allowed by default, and the embedded webserver no longer includes a `access-control-allow-origin: *` header by default.
 
+- LibreOffice upstream switched from Fresh/Still stable branches to a single Stable branch; `libreoffice` and `libreoffice-qt` work as before, but more specific aliases like `libreoffice-fresh` should be replaced.
+
 - `davmail` no longer supports building with GTK 2, and the `preferGtk3` override flag has been removed as GTK 3 is always used.
 
 - Support for the legacy U‐Boot image format has been removed from the Linux kernel builders, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index cc8a9e5f959b..9db6b11ea1a8 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -150,8 +150,8 @@
   withHelp ? true,
   withJava ? true,
   kdeIntegration ? false,
-  variant ? "fresh",
-  debugLogging ? variant == "still",
+  variant ? "stable",
+  debugLogging ? variant == "stable",
   qt6,
   kdePackages,
   symlinkJoin,
@@ -178,8 +178,7 @@
 }:
 
 assert builtins.elem variant [
-  "fresh"
-  "still"
+  "stable"
   "collabora"
   "collabora-coda"
 ];
@@ -287,26 +286,6 @@ let
     ];
   };
 
-  # required for libreoffice-still version 25.8.5.2
-  liborcus_0_20 = liborcus.overrideAttrs {
-    version = "0.20.1";
-
-    src = fetchFromGitLab {
-      owner = "orcus";
-      repo = "orcus";
-      rev = "0.20.1";
-      hash = "sha256-+YTK0EPgGHN4yKurJjuWWrAHzgtbc1dOvtppcvuRei4=";
-    };
-
-    buildInputs = [
-      boost188
-      libixion
-      mdds
-      python3
-      zlib
-    ];
-  };
-
   importVariant = f: import (./. + "/src-${variant}/${f}");
   # Update these files with:
   # nix-shell maintainers/scripts/update.nix --argstr package libreoffice-$VARIANT.unwrapped
@@ -399,11 +378,20 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't detect Qt paths from qmake, so our patched-in onese are used
     ./dont-detect-qt-paths-from-qmake.patch
 
+  ]
+  ++ lib.optionals (variant != "stable") [
+    # Fix build with Poppler 26.01
+    (fetchpatch2 {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
+      hash = "sha256-5JTTvJFIV5MG0Gz7y46wAr3q9tWdSVoZ9TJQlMJVqBc=";
+    })
+
     # Fix build with Poppler 26.02
     (fetchpatch2 {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.02.0.patch";
       hash = "sha256-IInhSoqTemDITB+AtkvVa9eGbodTbUGSpMMpC9N/mmg=";
     })
+
     # Fix build with Poppler 26.04
     (fetchpatch2 {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.04.0.patch";
@@ -420,13 +408,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-j66IsrzaqQ55MRVzhlw25guuoDtxx1D4XeJsBhgWP2c=";
     })
   ]
-  ++ lib.optionals (variant != "fresh") [
-    # Fix build with Poppler 26.01
-    (fetchpatch2 {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/libreoffice-still/-/raw/25.8.7-2/fix_build_with_poppler_26.01.0.patch";
-      hash = "sha256-5JTTvJFIV5MG0Gz7y46wAr3q9tWdSVoZ9TJQlMJVqBc=";
-    })
-  ]
   ++ lib.optionals (variant != "collabora" && variant != "collabora-coda") [
     # Revert part of https://github.com/LibreOffice/core/commit/6f60670877208612b5ea320b3677480ef6508abb that broke zlib linking
     ./readd-explicit-zlib-link.patch
@@ -608,10 +589,7 @@ stdenv.mkDerivation (finalAttrs: {
       mdds_2_1
       md4c
     ]
-    ++ optionals (variant == "still") [
-      liborcus_0_20
-    ]
-    ++ optionals (variant == "fresh") [
+    ++ optionals (variant == "stable") [
       fast-float
       liborcus
       md4c
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
deleted file mode 100644
index 00a2b02312cf..000000000000
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-fresh.patch
+++ /dev/null
@@ -1,416 +0,0 @@
-diff --git a/sc/Module_sc.mk b/sc/Module_sc.mk
-index 63dc4b92b90d..fc6d83da6448 100644
---- a/sc/Module_sc.mk
-+++ b/sc/Module_sc.mk
-@@ -70,8 +70,8 @@ endif
- 
- ifneq ($(DISABLE_GUI),TRUE)
- ifeq ($(OS),LINUX)
-+# CppunitTest_sc_tiledrendering hangs
- $(eval $(call gb_Module_add_check_targets,sc,\
--	CppunitTest_sc_tiledrendering \
- 	CppunitTest_sc_tiledrendering2 \
- ))
- endif
-diff --git a/sc/qa/extras/vba-macro-test.cxx b/sc/qa/extras/vba-macro-test.cxx
-index 4dc1f0fe93c4..46b506131719 100644
---- a/sc/qa/extras/vba-macro-test.cxx
-+++ b/sc/qa/extras/vba-macro-test.cxx
-@@ -355,7 +355,7 @@ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testVba)
- // Failed:  : Test change event for Range.FillRight:
- // Tests passed: 4
- // Tests failed: 4
--#if !defined(_WIN32)
-+#if 0 // flaky, see above
-         { u"Ranges-3.xls"_ustr,
-           u"vnd.sun.Star.script:VBAProject.testMacros.test?language=Basic&location=document"_ustr },
- #endif
-diff --git a/sc/qa/unit/ucalc_formula.cxx b/sc/qa/unit/ucalc_formula.cxx
-index 40d2c6f174de..9f540581133e 100644
---- a/sc/qa/unit/ucalc_formula.cxx
-+++ b/sc/qa/unit/ucalc_formula.cxx
-@@ -1507,6 +1507,8 @@ CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaAnnotateTrimOnDoubleRefs)
- 
- CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaRefUpdate)
- {
-+    return; // fails consistently on nixpkgs?
-+
-     m_pDoc->InsertTab(0, u"Formula"_ustr);
- 
-     sc::AutoCalcSwitch aACSwitch(*m_pDoc, true); // turn auto calc on.
-diff --git a/sw/qa/extras/layout/layout.cxx b/sw/qa/extras/layout/layout.cxx
-index 17055fa287ed..aa27d6969717 100644
---- a/sw/qa/extras/layout/layout.cxx
-+++ b/sw/qa/extras/layout/layout.cxx
-@@ -1364,6 +1364,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter, testRedlineFlysInHeader)
- #if !defined(MACOSX)
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter, TestTdf150606)
- {
-+    return; // flaky
-+
-     createSwDoc("tdf150606-1-min.odt");
- 
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-diff --git a/sw/qa/extras/layout/layout4.cxx b/sw/qa/extras/layout/layout4.cxx
-index eb9abea5a538..a2d511607a48 100644
---- a/sw/qa/extras/layout/layout4.cxx
-+++ b/sw/qa/extras/layout/layout4.cxx
-@@ -1518,6 +1518,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf104209VertRTL)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking a first bidi portion correctly underflows in LTR text
-     createSwDoc("tdf56408-ltr.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1532,6 +1533,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking a first bidi portion correctly underflows in RTL text
-     createSwDoc("tdf56408-rtl.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1546,6 +1548,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // The fix for tdf#56408 introduced a change to line breaking between text with
-     // direction changes. This test verifies behavior in the trivial case, when a
-     // break opportunity exists at the direction change boundary.
-@@ -1562,6 +1565,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408AfterFieldCrash)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify there is no crash/assertion for underflow after a number field
-     createSwDoc("tdf56408-after-field.fodt");
- }
-@@ -1619,6 +1623,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf164907_rowHeightAtLeast)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
-     createSwDoc("tdf157829-ltr.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1633,6 +1638,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829RTL)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
-     createSwDoc("tdf157829-rtl.fodt");
-     auto pXmlDoc = parseLayoutDump();
-diff --git a/sw/qa/extras/layout/layout5.cxx b/sw/qa/extras/layout/layout5.cxx
-index 5f008a55b1c0..c6ae2a9023de 100644
---- a/sw/qa/extras/layout/layout5.cxx
-+++ b/sw/qa/extras/layout/layout5.cxx
-@@ -1544,6 +1544,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf144450)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf166152)
- {
-+    return; // fails due to missing font: Noto Sans
-+
-     createSwDoc("tdf166152.fodt");
- 
-     auto* pWrtShell = getSwDocShell()->GetWrtShell();
-diff --git a/sw/qa/extras/tiledrendering/tiledrendering.cxx b/sw/qa/extras/tiledrendering/tiledrendering.cxx
-index 0f0cd9ed3403..b40b3240120c 100644
---- a/sw/qa/extras/tiledrendering/tiledrendering.cxx
-+++ b/sw/qa/extras/tiledrendering/tiledrendering.cxx
-@@ -3754,6 +3754,8 @@ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testRedlineTooltip)
- // toggling Formatting Marks on/off for one view should have no effect on other views
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testToggleFormattingMarks)
- {
-+    return; // fails consistently
-+
-     SwXTextDocument* pXTextDocument = createDoc();
-     int nView1 = SfxLokHelper::getView();
- 
-diff --git a/unoxml/qa/unit/rdftest.cxx b/unoxml/qa/unit/rdftest.cxx
-index 61c556369d21..c91befbbada2 100644
---- a/unoxml/qa/unit/rdftest.cxx
-+++ b/unoxml/qa/unit/rdftest.cxx
-@@ -962,6 +962,7 @@ CPPUNIT_TEST_FIXTURE(RDFStreamTest, testTdf123293)
- 
- CPPUNIT_TEST_FIXTURE(RDFStreamTest, testDocumentMetadataAccess)
- {
-+    return; // fails on aarch64
-     loadFromURL(u"private:factory/swriter"_ustr);
- 
-     uno::Reference<rdf::XDocumentMetadataAccess> xDocumentMetadataAccess(mxComponent,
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
-diff --git i/sc/qa/extras/scsolverobj.cxx w/sc/qa/extras/scsolverobj.cxx
-index 0537b6e4f4ffdae3b094457db0034f2de8676608..8ce4deaa368f11fdc7eb36fec4e75501fa51ea7d 100644
---- i/sc/qa/extras/scsolverobj.cxx
-+++ w/sc/qa/extras/scsolverobj.cxx
-@@ -74,6 +74,7 @@ void ScSolverSettingsObj::testCellRangeAddress(const uno::Any& rExpected, const
- // Creates a model using the XSolverSettings API checks if it is accessible via the API
- void ScSolverSettingsObj::testXSolverSettings()
- {
-+    return;
-     uno::Reference<sheet::XSpreadsheetDocument> xDoc(mxComponent, uno::UNO_QUERY_THROW);
-     uno::Reference<container::XIndexAccess> xIndex(xDoc->getSheets(), uno::UNO_QUERY_THROW);
-     uno::Reference<sheet::XSpreadsheet> xSheet(xIndex->getByIndex(0), uno::UNO_QUERY_THROW);
-diff --git i/reportdesign/qa/unit/ReportDesignBasicTests.cxx w/reportdesign/qa/unit/ReportDesignBasicTests.cxx
-index 875aca028be9..41df1e3e7ab0 100644
---- i/reportdesign/qa/unit/ReportDesignBasicTests.cxx
-+++ w/reportdesign/qa/unit/ReportDesignBasicTests.cxx
-@@ -37,6 +37,7 @@ public:
-
- CPPUNIT_TEST_FIXTURE(RptBasicTest, roundTripTest)
- {
-+    return; // com.sun.star.io.WrongFormatException: {Message: "The extension is not installed."
-     // Test loading and saving an already prepared Report
-     // This is a very general test designed to catch crashes
-     // on import and saving
-@@ -61,6 +62,7 @@ CPPUNIT_TEST_FIXTURE(RptBasicTest, roundTripTest)
-
- CPPUNIT_TEST_FIXTURE(RptBasicTest, multiGroupingSameFieldIntervals)
- {
-+    return; // com.sun.star.io.WrongFormatException: {Message: "The extension is not installed."
-     // ODB fixture must contain a table and a report that groups on the same field twice
-     // with different settings (e.g., INTERVAL 5 and INTERVAL 10). The report should be
-     // prepared to reproduce the original failure (Column not found: INT_count_...).
-diff --git i/sc/qa/unit/subsequent_filters_test3.cxx w/sc/qa/unit/subsequent_filters_test3.cxx
-index fb5343932ac7..b48c3e9c08c7 100644
---- i/sc/qa/unit/subsequent_filters_test3.cxx
-+++ w/sc/qa/unit/subsequent_filters_test3.cxx
-@@ -888,6 +888,7 @@ CPPUNIT_TEST_FIXTURE(ScFiltersTest3, testAutoheight2Rows)
-
- CPPUNIT_TEST_FIXTURE(ScFiltersTest3, testXLSDefColWidth)
- {
-+    return; // flaky layout test; depends on the system font versions?
-     // XLS has only 256 columns; but on import, we need to set default width to all above that limit
-     createScDoc("xls/chartx.xls");
-     ScDocument* pDoc = getScDoc();
-diff --git i/sd/qa/filter/eppt/eppt.cxx w/sd/qa/filter/eppt/eppt.cxx
-index 460a6c10db1f..d455d0973449 100644
---- i/sd/qa/filter/eppt/eppt.cxx
-+++ w/sd/qa/filter/eppt/eppt.cxx
-@@ -113,6 +113,7 @@ CPPUNIT_TEST_FIXTURE(Test, testThemeExport)
-
- CPPUNIT_TEST_FIXTURE(Test, testLoopingFromAnimation)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     // Given a media shape that has an animation that specifies looping for the video:
-     loadFromFile(u"video-loop.pptx");
-
-diff --git i/sd/qa/unit/export-tests.cxx w/sd/qa/unit/export-tests.cxx
-index 15c867227d8f..53071c9a0eff 100644
---- i/sd/qa/unit/export-tests.cxx
-+++ w/sd/qa/unit/export-tests.cxx
-@@ -1065,6 +1065,7 @@ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfTextPos)
-
- CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfFont)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     auto pPdfium = vcl::pdf::PDFiumLibrary::get();
-     if (!pPdfium)
-         return;
-@@ -1104,6 +1105,7 @@ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfFont)
-
- CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfHindi)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     auto pPdfium = vcl::pdf::PDFiumLibrary::get();
-     if (!pPdfium)
-         return;
-diff --git i/sd/qa/unit/SVGExportTests.cxx w/sd/qa/unit/SVGExportTests.cxx
-index 5f73bad89f3b..d1ff4ccf7f5f 100644
---- i/sd/qa/unit/SVGExportTests.cxx
-+++ w/sd/qa/unit/SVGExportTests.cxx
-@@ -149,6 +149,7 @@ public:
-
-     void testSVGExportEmbeddedVideo()
-     {
-+        return; // Failed to connect PipeWire event context (errno: 112)
-         loadFromFile(u"slide-video-thumbnail.odp");
-         save(TestFilter::SVG_IMPRESS);
-
-diff --git i/sd/qa/unit/export-tests-ooxml2.cxx w/sd/qa/unit/export-tests-ooxml2.cxx
-index 9678eabb27ee..05deb6f234b7 100644
---- i/sd/qa/unit/export-tests-ooxml2.cxx
-+++ w/sd/qa/unit/export-tests-ooxml2.cxx
-@@ -1290,6 +1290,7 @@ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testRotateFlip)
-
- CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf106867)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     createSdImpressDoc("pptx/tdf106867.pptx");
-     save(TestFilter::PPTX);
-
-@@ -1915,6 +1916,7 @@ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf59323_slideFooters)
-
- CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf53970)
- {
-+    return; // error: XDG_RUNTIME_DIR is invalid or not set in the environment.
-     // Embedded media file
-     {
-         createSdImpressDoc("odp/tdf53970.odp");
-diff --git i/slideshow/qa/engine/engine.cxx w/slideshow/qa/engine/engine.cxx
-index 6644ddae0d4c..fb4a70b1e700 100644
---- i/slideshow/qa/engine/engine.cxx
-+++ w/slideshow/qa/engine/engine.cxx
-@@ -54,6 +54,7 @@ GetFirstCommandNodeOfPage(const uno::Reference<drawing::XDrawPage>& xPage)
-
- CPPUNIT_TEST_FIXTURE(Test, testLoopingFromAnimation)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     // Given a document with a looping video, the looping is defined as part of its auto-play
-     // animation (and not on the media shape):
-     loadFromFile(u"video-loop.pptx");
-diff --git i/xmloff/qa/unit/draw.cxx w/xmloff/qa/unit/draw.cxx
-index 92f810ef8bb7..bda56abe3f24 100644
---- i/xmloff/qa/unit/draw.cxx
-+++ w/xmloff/qa/unit/draw.cxx
-@@ -164,6 +164,7 @@ CPPUNIT_TEST_FIXTURE(XmloffDrawTest, testThemeExport)
-
- CPPUNIT_TEST_FIXTURE(XmloffDrawTest, testVideoSnapshot)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     // Execute ODP import:
-     loadFromFile(u"video-snapshot.odp");
-     uno::Reference<drawing::XDrawPagesSupplier> xDrawPagesSupplier(mxComponent,
-diff --git i/svx/qa/unit/svdraw.cxx w/svx/qa/unit/svdraw.cxx
-index b3b8ce14e227..eae079a6a717 100644
---- i/svx/qa/unit/svdraw.cxx
-+++ w/svx/qa/unit/svdraw.cxx
-@@ -571,6 +571,7 @@ CPPUNIT_TEST_FIXTURE(SvdrawTest, testMaterialSpecular)
-
- CPPUNIT_TEST_FIXTURE(SvdrawTest, testVideoSnapshot)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     // Given a slide with a media shape, containing a 4 sec video, red-green-blue-black being the 4
-     // seconds:
-     loadFromFile(u"video-snapshot.pptx");
-diff --git i/sw/qa/extras/layout/layout4.cxx w/sw/qa/extras/layout/layout4.cxx
-index b1e3897acd12..d4d29bd6090c 100644
---- i/sw/qa/extras/layout/layout4.cxx
-+++ w/sw/qa/extras/layout/layout4.cxx
-@@ -380,6 +380,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, testTdf145826)
-
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, testTable0HeightRows)
- {
-+    return; // flaky layout test; depends on the system font versions?
-     createSwDoc("table-0-height-rows.fodt");
-
-     xmlDocUniquePtr pXmlDoc = parseLayoutDump();
-diff --git i/sw/qa/extras/layout/layout6.cxx w/sw/qa/extras/layout/layout6.cxx
-index 59571bcdf03f..7853bc378951 100644
---- i/sw/qa/extras/layout/layout6.cxx
-+++ w/sw/qa/extras/layout/layout6.cxx
-@@ -485,6 +485,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter6, testTdf158658c)
-
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter6, testTdf155177)
- {
-+    return; // flaky
-+
-     createSwDoc("tdf155177-1-min.odt");
-
-     uno::Reference<beans::XPropertySet> xStyle(
-diff --git i/sw/qa/extras/uiwriter/uiwriter4.cxx w/sw/qa/extras/uiwriter/uiwriter4.cxx
-index a4c3b4a62bbc..8a41e4a9b2ed 100644
---- i/sw/qa/extras/uiwriter/uiwriter4.cxx
-+++ w/sw/qa/extras/uiwriter/uiwriter4.cxx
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
- {
-+    return; // fails on aarch64
-     // Insert a page break.
-     createSwDoc();
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-@@ -2105,6 +2108,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf106736)
-
- CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testMsWordCompTrailingBlanks)
- {
-+    return; // fails on aarch64
-     // The option is true in settings.xml
-     createSwDoc("MsWordCompTrailingBlanksTrue.odt");
-     SwDoc* pDoc = getSwDoc();
-diff --git i/vcl/qa/cppunit/pdfexport/pdfexport.cxx w/vcl/qa/cppunit/pdfexport/pdfexport.cxx
-index 7766c3aa3e76..bb00df6ba673 100644
---- i/vcl/qa/cppunit/pdfexport/pdfexport.cxx
-+++ w/vcl/qa/cppunit/pdfexport/pdfexport.cxx
-@@ -392,6 +392,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest, testTdf107868)
- /// Tests that embedded video from Impress is not exported as a linked one.
- CPPUNIT_TEST_FIXTURE(PdfExportTest, testTdf105093)
- {
-+    return; // Failed to connect PipeWire event context (errno: 112)
-     vcl::filter::PDFDocument aDocument;
-     load(u"tdf105093.odp", aDocument);
-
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
-diff --git i/sc/qa/unit/subsequent_export_test2.cxx w/sc/qa/unit/subsequent_export_test2.cxx
-index 956838656b28..70b38e4d59ba 100644
---- i/sc/qa/unit/subsequent_export_test2.cxx
-+++ w/sc/qa/unit/subsequent_export_test2.cxx
-@@ -100,6 +100,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringXLSX)
- 
- CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
- {
-+    return;
-     // this doc is configured with CalcA1 ref syntax
-     createScDoc("xlsx/empty.xlsx");
- 
-@@ -137,6 +138,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
- 
- CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringUnspecified)
- {
-+    return;
-     createScDoc();
- 
-     ScDocument* pDoc = getScDoc();
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
new file mode 100644
index 000000000000..00a2b02312cf
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests-stable.patch
@@ -0,0 +1,416 @@
+diff --git a/sc/Module_sc.mk b/sc/Module_sc.mk
+index 63dc4b92b90d..fc6d83da6448 100644
+--- a/sc/Module_sc.mk
++++ b/sc/Module_sc.mk
+@@ -70,8 +70,8 @@ endif
+ 
+ ifneq ($(DISABLE_GUI),TRUE)
+ ifeq ($(OS),LINUX)
++# CppunitTest_sc_tiledrendering hangs
+ $(eval $(call gb_Module_add_check_targets,sc,\
+-	CppunitTest_sc_tiledrendering \
+ 	CppunitTest_sc_tiledrendering2 \
+ ))
+ endif
+diff --git a/sc/qa/extras/vba-macro-test.cxx b/sc/qa/extras/vba-macro-test.cxx
+index 4dc1f0fe93c4..46b506131719 100644
+--- a/sc/qa/extras/vba-macro-test.cxx
++++ b/sc/qa/extras/vba-macro-test.cxx
+@@ -355,7 +355,7 @@ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testVba)
+ // Failed:  : Test change event for Range.FillRight:
+ // Tests passed: 4
+ // Tests failed: 4
+-#if !defined(_WIN32)
++#if 0 // flaky, see above
+         { u"Ranges-3.xls"_ustr,
+           u"vnd.sun.Star.script:VBAProject.testMacros.test?language=Basic&location=document"_ustr },
+ #endif
+diff --git a/sc/qa/unit/ucalc_formula.cxx b/sc/qa/unit/ucalc_formula.cxx
+index 40d2c6f174de..9f540581133e 100644
+--- a/sc/qa/unit/ucalc_formula.cxx
++++ b/sc/qa/unit/ucalc_formula.cxx
+@@ -1507,6 +1507,8 @@ CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaAnnotateTrimOnDoubleRefs)
+ 
+ CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaRefUpdate)
+ {
++    return; // fails consistently on nixpkgs?
++
+     m_pDoc->InsertTab(0, u"Formula"_ustr);
+ 
+     sc::AutoCalcSwitch aACSwitch(*m_pDoc, true); // turn auto calc on.
+diff --git a/sw/qa/extras/layout/layout.cxx b/sw/qa/extras/layout/layout.cxx
+index 17055fa287ed..aa27d6969717 100644
+--- a/sw/qa/extras/layout/layout.cxx
++++ b/sw/qa/extras/layout/layout.cxx
+@@ -1364,6 +1364,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter, testRedlineFlysInHeader)
+ #if !defined(MACOSX)
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter, TestTdf150606)
+ {
++    return; // flaky
++
+     createSwDoc("tdf150606-1-min.odt");
+ 
+     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
+diff --git a/sw/qa/extras/layout/layout4.cxx b/sw/qa/extras/layout/layout4.cxx
+index eb9abea5a538..a2d511607a48 100644
+--- a/sw/qa/extras/layout/layout4.cxx
++++ b/sw/qa/extras/layout/layout4.cxx
+@@ -1518,6 +1518,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf104209VertRTL)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // Verify that line breaking a first bidi portion correctly underflows in LTR text
+     createSwDoc("tdf56408-ltr.fodt");
+     auto pXmlDoc = parseLayoutDump();
+@@ -1532,6 +1533,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // Verify that line breaking a first bidi portion correctly underflows in RTL text
+     createSwDoc("tdf56408-rtl.fodt");
+     auto pXmlDoc = parseLayoutDump();
+@@ -1546,6 +1548,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // The fix for tdf#56408 introduced a change to line breaking between text with
+     // direction changes. This test verifies behavior in the trivial case, when a
+     // break opportunity exists at the direction change boundary.
+@@ -1562,6 +1565,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408AfterFieldCrash)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // Verify there is no crash/assertion for underflow after a number field
+     createSwDoc("tdf56408-after-field.fodt");
+ }
+@@ -1619,6 +1623,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf164907_rowHeightAtLeast)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
+     createSwDoc("tdf157829-ltr.fodt");
+     auto pXmlDoc = parseLayoutDump();
+@@ -1633,6 +1638,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829RTL)
+ {
++    return; // fails due to missing font: Noto Sans Hebrew
+     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
+     createSwDoc("tdf157829-rtl.fodt");
+     auto pXmlDoc = parseLayoutDump();
+diff --git a/sw/qa/extras/layout/layout5.cxx b/sw/qa/extras/layout/layout5.cxx
+index 5f008a55b1c0..c6ae2a9023de 100644
+--- a/sw/qa/extras/layout/layout5.cxx
++++ b/sw/qa/extras/layout/layout5.cxx
+@@ -1544,6 +1544,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf144450)
+ 
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf166152)
+ {
++    return; // fails due to missing font: Noto Sans
++
+     createSwDoc("tdf166152.fodt");
+ 
+     auto* pWrtShell = getSwDocShell()->GetWrtShell();
+diff --git a/sw/qa/extras/tiledrendering/tiledrendering.cxx b/sw/qa/extras/tiledrendering/tiledrendering.cxx
+index 0f0cd9ed3403..b40b3240120c 100644
+--- a/sw/qa/extras/tiledrendering/tiledrendering.cxx
++++ b/sw/qa/extras/tiledrendering/tiledrendering.cxx
+@@ -3754,6 +3754,8 @@ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testRedlineTooltip)
+ // toggling Formatting Marks on/off for one view should have no effect on other views
+ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testToggleFormattingMarks)
+ {
++    return; // fails consistently
++
+     SwXTextDocument* pXTextDocument = createDoc();
+     int nView1 = SfxLokHelper::getView();
+ 
+diff --git a/unoxml/qa/unit/rdftest.cxx b/unoxml/qa/unit/rdftest.cxx
+index 61c556369d21..c91befbbada2 100644
+--- a/unoxml/qa/unit/rdftest.cxx
++++ b/unoxml/qa/unit/rdftest.cxx
+@@ -962,6 +962,7 @@ CPPUNIT_TEST_FIXTURE(RDFStreamTest, testTdf123293)
+ 
+ CPPUNIT_TEST_FIXTURE(RDFStreamTest, testDocumentMetadataAccess)
+ {
++    return; // fails on aarch64
+     loadFromURL(u"private:factory/swriter"_ustr);
+ 
+     uno::Reference<rdf::XDocumentMetadataAccess> xDocumentMetadataAccess(mxComponent,
+diff --git a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
+index 203b9cebc1df..b07082f1e6b1 100644
+--- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
++++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
+@@ -6077,6 +6077,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf162750SmallCapsLigature)
+ 
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf164106SplitReorderedClusters)
+ {
++    return; // fails due to missing font: Noto Sans
+     saveAsPDF(u"tdf164106.fodt");
+ 
+     auto pPdfDocument = parsePDFExport();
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
+diff --git i/reportdesign/qa/unit/ReportDesignBasicTests.cxx w/reportdesign/qa/unit/ReportDesignBasicTests.cxx
+index 875aca028be9..41df1e3e7ab0 100644
+--- i/reportdesign/qa/unit/ReportDesignBasicTests.cxx
++++ w/reportdesign/qa/unit/ReportDesignBasicTests.cxx
+@@ -37,6 +37,7 @@ public:
+
+ CPPUNIT_TEST_FIXTURE(RptBasicTest, roundTripTest)
+ {
++    return; // com.sun.star.io.WrongFormatException: {Message: "The extension is not installed."
+     // Test loading and saving an already prepared Report
+     // This is a very general test designed to catch crashes
+     // on import and saving
+@@ -61,6 +62,7 @@ CPPUNIT_TEST_FIXTURE(RptBasicTest, roundTripTest)
+
+ CPPUNIT_TEST_FIXTURE(RptBasicTest, multiGroupingSameFieldIntervals)
+ {
++    return; // com.sun.star.io.WrongFormatException: {Message: "The extension is not installed."
+     // ODB fixture must contain a table and a report that groups on the same field twice
+     // with different settings (e.g., INTERVAL 5 and INTERVAL 10). The report should be
+     // prepared to reproduce the original failure (Column not found: INT_count_...).
+diff --git i/sc/qa/unit/subsequent_filters_test3.cxx w/sc/qa/unit/subsequent_filters_test3.cxx
+index fb5343932ac7..b48c3e9c08c7 100644
+--- i/sc/qa/unit/subsequent_filters_test3.cxx
++++ w/sc/qa/unit/subsequent_filters_test3.cxx
+@@ -888,6 +888,7 @@ CPPUNIT_TEST_FIXTURE(ScFiltersTest3, testAutoheight2Rows)
+
+ CPPUNIT_TEST_FIXTURE(ScFiltersTest3, testXLSDefColWidth)
+ {
++    return; // flaky layout test; depends on the system font versions?
+     // XLS has only 256 columns; but on import, we need to set default width to all above that limit
+     createScDoc("xls/chartx.xls");
+     ScDocument* pDoc = getScDoc();
+diff --git i/sd/qa/filter/eppt/eppt.cxx w/sd/qa/filter/eppt/eppt.cxx
+index 460a6c10db1f..d455d0973449 100644
+--- i/sd/qa/filter/eppt/eppt.cxx
++++ w/sd/qa/filter/eppt/eppt.cxx
+@@ -113,6 +113,7 @@ CPPUNIT_TEST_FIXTURE(Test, testThemeExport)
+
+ CPPUNIT_TEST_FIXTURE(Test, testLoopingFromAnimation)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     // Given a media shape that has an animation that specifies looping for the video:
+     loadFromFile(u"video-loop.pptx");
+
+diff --git i/sd/qa/unit/export-tests.cxx w/sd/qa/unit/export-tests.cxx
+index 15c867227d8f..53071c9a0eff 100644
+--- i/sd/qa/unit/export-tests.cxx
++++ w/sd/qa/unit/export-tests.cxx
+@@ -1065,6 +1065,7 @@ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfTextPos)
+
+ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfFont)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     auto pPdfium = vcl::pdf::PDFiumLibrary::get();
+     if (!pPdfium)
+         return;
+@@ -1104,6 +1105,7 @@ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfFont)
+
+ CPPUNIT_TEST_FIXTURE(SdExportTest, testExplodedPdfHindi)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     auto pPdfium = vcl::pdf::PDFiumLibrary::get();
+     if (!pPdfium)
+         return;
+diff --git i/sd/qa/unit/SVGExportTests.cxx w/sd/qa/unit/SVGExportTests.cxx
+index 5f73bad89f3b..d1ff4ccf7f5f 100644
+--- i/sd/qa/unit/SVGExportTests.cxx
++++ w/sd/qa/unit/SVGExportTests.cxx
+@@ -149,6 +149,7 @@ public:
+
+     void testSVGExportEmbeddedVideo()
+     {
++        return; // Failed to connect PipeWire event context (errno: 112)
+         loadFromFile(u"slide-video-thumbnail.odp");
+         save(TestFilter::SVG_IMPRESS);
+
+diff --git i/sd/qa/unit/export-tests-ooxml2.cxx w/sd/qa/unit/export-tests-ooxml2.cxx
+index 9678eabb27ee..05deb6f234b7 100644
+--- i/sd/qa/unit/export-tests-ooxml2.cxx
++++ w/sd/qa/unit/export-tests-ooxml2.cxx
+@@ -1290,6 +1290,7 @@ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testRotateFlip)
+
+ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf106867)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     createSdImpressDoc("pptx/tdf106867.pptx");
+     save(TestFilter::PPTX);
+
+@@ -1915,6 +1916,7 @@ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf59323_slideFooters)
+
+ CPPUNIT_TEST_FIXTURE(SdOOXMLExportTest2, testTdf53970)
+ {
++    return; // error: XDG_RUNTIME_DIR is invalid or not set in the environment.
+     // Embedded media file
+     {
+         createSdImpressDoc("odp/tdf53970.odp");
+diff --git i/slideshow/qa/engine/engine.cxx w/slideshow/qa/engine/engine.cxx
+index 6644ddae0d4c..fb4a70b1e700 100644
+--- i/slideshow/qa/engine/engine.cxx
++++ w/slideshow/qa/engine/engine.cxx
+@@ -54,6 +54,7 @@ GetFirstCommandNodeOfPage(const uno::Reference<drawing::XDrawPage>& xPage)
+
+ CPPUNIT_TEST_FIXTURE(Test, testLoopingFromAnimation)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     // Given a document with a looping video, the looping is defined as part of its auto-play
+     // animation (and not on the media shape):
+     loadFromFile(u"video-loop.pptx");
+diff --git i/xmloff/qa/unit/draw.cxx w/xmloff/qa/unit/draw.cxx
+index 92f810ef8bb7..bda56abe3f24 100644
+--- i/xmloff/qa/unit/draw.cxx
++++ w/xmloff/qa/unit/draw.cxx
+@@ -164,6 +164,7 @@ CPPUNIT_TEST_FIXTURE(XmloffDrawTest, testThemeExport)
+
+ CPPUNIT_TEST_FIXTURE(XmloffDrawTest, testVideoSnapshot)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     // Execute ODP import:
+     loadFromFile(u"video-snapshot.odp");
+     uno::Reference<drawing::XDrawPagesSupplier> xDrawPagesSupplier(mxComponent,
+diff --git i/svx/qa/unit/svdraw.cxx w/svx/qa/unit/svdraw.cxx
+index b3b8ce14e227..eae079a6a717 100644
+--- i/svx/qa/unit/svdraw.cxx
++++ w/svx/qa/unit/svdraw.cxx
+@@ -571,6 +571,7 @@ CPPUNIT_TEST_FIXTURE(SvdrawTest, testMaterialSpecular)
+
+ CPPUNIT_TEST_FIXTURE(SvdrawTest, testVideoSnapshot)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     // Given a slide with a media shape, containing a 4 sec video, red-green-blue-black being the 4
+     // seconds:
+     loadFromFile(u"video-snapshot.pptx");
+diff --git i/sw/qa/extras/layout/layout4.cxx w/sw/qa/extras/layout/layout4.cxx
+index b1e3897acd12..d4d29bd6090c 100644
+--- i/sw/qa/extras/layout/layout4.cxx
++++ w/sw/qa/extras/layout/layout4.cxx
+@@ -380,6 +380,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, testTdf145826)
+
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, testTable0HeightRows)
+ {
++    return; // flaky layout test; depends on the system font versions?
+     createSwDoc("table-0-height-rows.fodt");
+
+     xmlDocUniquePtr pXmlDoc = parseLayoutDump();
+diff --git i/sw/qa/extras/layout/layout6.cxx w/sw/qa/extras/layout/layout6.cxx
+index 59571bcdf03f..7853bc378951 100644
+--- i/sw/qa/extras/layout/layout6.cxx
++++ w/sw/qa/extras/layout/layout6.cxx
+@@ -485,6 +485,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter6, testTdf158658c)
+
+ CPPUNIT_TEST_FIXTURE(SwLayoutWriter6, testTdf155177)
+ {
++    return; // flaky
++
+     createSwDoc("tdf155177-1-min.odt");
+
+     uno::Reference<beans::XPropertySet> xStyle(
+diff --git i/sw/qa/extras/uiwriter/uiwriter4.cxx w/sw/qa/extras/uiwriter/uiwriter4.cxx
+index a4c3b4a62bbc..8a41e4a9b2ed 100644
+--- i/sw/qa/extras/uiwriter/uiwriter4.cxx
++++ w/sw/qa/extras/uiwriter/uiwriter4.cxx
+@@ -94,6 +94,7 @@ void SwUiWriterTest4::mergeDocs(const char* aDestDoc, const char* aInsertDoc)
+
+ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96515)
+ {
++    return; // assertion failed?
+     // Enable hide whitespace mode.
+     createSwDoc();
+     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
+@@ -552,6 +553,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96943)
+
+ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96536)
+ {
++    return; // fails on aarch64
+     // Enable hide whitespace mode.
+     createSwDoc();
+     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
+@@ -963,6 +965,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testRemoveBookmarkTextAndAddNewAfterReload
+
+ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf96961)
+ {
++    return; // fails on aarch64
+     // Insert a page break.
+     createSwDoc();
+     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
+@@ -2105,6 +2108,7 @@ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testTdf106736)
+
+ CPPUNIT_TEST_FIXTURE(SwUiWriterTest4, testMsWordCompTrailingBlanks)
+ {
++    return; // fails on aarch64
+     // The option is true in settings.xml
+     createSwDoc("MsWordCompTrailingBlanksTrue.odt");
+     SwDoc* pDoc = getSwDoc();
+diff --git i/vcl/qa/cppunit/pdfexport/pdfexport.cxx w/vcl/qa/cppunit/pdfexport/pdfexport.cxx
+index 7766c3aa3e76..bb00df6ba673 100644
+--- i/vcl/qa/cppunit/pdfexport/pdfexport.cxx
++++ w/vcl/qa/cppunit/pdfexport/pdfexport.cxx
+@@ -392,6 +392,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest, testTdf107868)
+ /// Tests that embedded video from Impress is not exported as a linked one.
+ CPPUNIT_TEST_FIXTURE(PdfExportTest, testTdf105093)
+ {
++    return; // Failed to connect PipeWire event context (errno: 112)
+     vcl::filter::PDFDocument aDocument;
+     load(u"tdf105093.odp", aDocument);
+
+diff --git i/vcl/qa/cppunit/pdfexport/pdfexport2.cxx w/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
+index b9c560f422b5..e415b1fcc807 100644
+--- i/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
++++ w/vcl/qa/cppunit/pdfexport/pdfexport2.cxx
+@@ -6320,6 +6320,7 @@ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTextBoxRuby)
+
+ CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf166044ContFootnoteOnlyOnePgNum)
+ {
++    return; // fails due to missing font: Noto Sans Lao
+     saveAsPDF(u"tdf166044-cont-footnote-one-pgnum.fodt");
+
+     auto pPdfDocument = parsePDFExport();
+diff --git a/svgio/qa/cppunit/data/tdf160386.svg b/svgio/qa/cppunit/data/tdf160386.svg
+index 1644b0d15514..cf429508bcd4 100644
+--- a/svgio/qa/cppunit/data/tdf160386.svg
++++ b/svgio/qa/cppunit/data/tdf160386.svg
+@@ -8,7 +8,6 @@
+     <text systemLanguage="en">Hello!</text>
+     <text systemLanguage="es">Hola!</text>
+     <text systemLanguage="fr">Bonjour!</text>
+-    <text systemLanguage="ja">こんにちは</text>
+     <text systemLanguage="ru">Привет!</text>
+     <text>☺</text>
+   </switch>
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
diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-still.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-still.patch
deleted file mode 100644
index 50a1a9747c17..000000000000
--- a/pkgs/applications/office/libreoffice/skip-broken-tests-still.patch
+++ /dev/null
@@ -1,253 +0,0 @@
---- a/sc/qa/extras/vba-macro-test.cxx
-+++ b/sc/qa/extras/vba-macro-test.cxx
-@@ -355,7 +355,7 @@ CPPUNIT_TEST_FIXTURE(VBAMacroTest, testVba)
- // Failed:  : Test change event for Range.FillRight:
- // Tests passed: 4
- // Tests failed: 4
--#if !defined(_WIN32)
-+#if 0 // flaky, see above
-         { u"Ranges-3.xls"_ustr,
-           u"vnd.sun.Star.script:VBAProject.testMacros.test?language=Basic&location=document"_ustr },
- #endif
---- a/sc/qa/unit/tiledrendering/tiledrendering.cxx
-+++ b/sc/qa/unit/tiledrendering/tiledrendering.cxx
-@@ -2954,6 +2954,7 @@ CPPUNIT_TEST_FIXTURE(ScTiledRenderingTest, testCommentCellCopyPaste)
- 
- CPPUNIT_TEST_FIXTURE(ScTiledRenderingTest, testInvalidEntrySave)
- {
-+    return; // hangs (forever?)
-     loadFromFile(u"validity.xlsx");
- 
-     // .uno:Save modifies the original file, make a copy first
-@@ -3212,6 +3213,7 @@ CPPUNIT_TEST_FIXTURE(ScTiledRenderingTest, testUndoReorderingMulti)
-
-  CPPUNIT_TEST_FIXTURE(ScTiledRenderingTest, testGetViewRenderState)
- {
-+    return; // fails on aarch64
-     // Add a pair of schemes, last added is the default
-     svtools::EditableColorConfig aColorConfig;
-     aColorConfig.AddScheme(u"Dark"_ustr);   
---- a/sc/qa/unit/ucalc_formula.cxx
-+++ b/sc/qa/unit/ucalc_formula.cxx
-@@ -1507,6 +1507,8 @@ CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaAnnotateTrimOnDoubleRefs)
- 
- CPPUNIT_TEST_FIXTURE(TestFormula, testFormulaRefUpdate)
- {
-+    return; // fails consistently on nixpkgs?
-+
-     m_pDoc->InsertTab(0, u"Formula"_ustr);
- 
-     sc::AutoCalcSwitch aACSwitch(*m_pDoc, true); // turn auto calc on.
---- a/sw/qa/extras/tiledrendering/tiledrendering.cxx
-+++ b/sw/qa/extras/tiledrendering/tiledrendering.cxx
-@@ -447,6 +447,8 @@ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testSearchAll)
- 
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testSearchAllNotifications)
- {
-+    return; // flaky on GTK
-+
-     createDoc("search.odt");
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
-     setupLibreOfficeKitViewCallback(pWrtShell->GetSfxViewShell());
-@@ -970,6 +972,8 @@ namespace {
- 
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testMissingInvalidation)
- {
-+    return; // flaky on GTK
-+
-     // Create two views.
-     SwXTextDocument* pXTextDocument = createDoc("dummy.fodt");
-     ViewCallback aView1;
-@@ -1003,6 +1007,8 @@ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testMissingInvalidation)
- 
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testViewCursors)
- {
-+    return; // flaky on GTK
-+
-     SwXTextDocument* pXTextDocument = createDoc("dummy.fodt");
-     ViewCallback aView1;
-     SfxLokHelper::createView();
-@@ -3197,6 +3203,8 @@ CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testRedlineNotificationDuringSave)
- 
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testHyperlink)
- {
-+    return; // flaky on GTK
-+
-     comphelper::LibreOfficeKit::setViewIdForVisCursorInvalidation(true);
-     SwXTextDocument* pXTextDocument = createDoc("hyperlink.odt");
-     SwWrtShell* pWrtShell = pXTextDocument->GetDocShell()->GetWrtShell();
-@@ -3407,6 +3415,8 @@ static void lcl_extractHandleParameters(std::string_view selection, sal_Int32& i
- 
- CPPUNIT_TEST_FIXTURE(SwTiledRenderingTest, testMoveShapeHandle)
- {
-+    return; // flaky on GTK
-+
-     createDoc("shape.fodt");
- 
-     SwWrtShell* pWrtShell = getSwDocShell()->GetWrtShell();
---- a/sdext/qa/unit/pdfimport.cxx	2025-03-22 14:46:52.202082763 +0100
-+++ b/sdext/qa/unit/pdfimport.cxx	2025-03-22 14:49:22.947719369 +0100
-@@ -785,6 +785,7 @@
- 
-         void testTdf104597_textrun()
-         {
-+            return; // apparently geometry-sensitive ?
- #if HAVE_FEATURE_POPPLER
-             rtl::Reference<pdfi::PDFIRawAdaptor> xAdaptor(new pdfi::PDFIRawAdaptor(OUString(), getComponentContext()));
-             xAdaptor->setTreeVisitorFactory(createDrawTreeVisitorFactory());
---- a/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-03-22 14:51:45.421728759 +0100
-+++ b/vcl/qa/cppunit/pdfexport/pdfexport2.cxx	2025-03-22 14:51:59.684729699 +0100
-@@ -5721,6 +5721,7 @@
- 
- CPPUNIT_TEST_FIXTURE(PdfExportTest2, testTdf164106SplitReorderedClusters)
- {
-+    return; // Unsure where the extra objects on the page come from
-     aMediaDescriptor[u"FilterName"_ustr] <<= u"writer_pdf_Export"_ustr;
-     saveAsPDF(u"tdf164106.fodt");
- 
---- a/sw/qa/extras/layout/layout3.cxx
-+++ b/sw/qa/extras/layout/layout3.cxx
-@@ -1388,6 +1388,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter3, testTdf158658c)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter3, testTdf155177)
- {
-+    return; // flaky
-+
-     createSwDoc("tdf155177-1-min.odt");
-
-     uno::Reference<beans::XPropertySet> xStyle(
---- a/sw/qa/extras/layout/layout4.cxx
-+++ b/sw/qa/extras/layout/layout4.cxx
-@@ -1518,6 +1518,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf104209VertRTL)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking a first bidi portion correctly underflows in LTR text
-     createSwDoc("tdf56408-ltr.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1532,6 +1533,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408LTR)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking a first bidi portion correctly underflows in RTL text
-     createSwDoc("tdf56408-rtl.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1546,6 +1548,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408RTL)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // The fix for tdf#56408 introduced a change to line breaking between text with
-     // direction changes. This test verifies behavior in the trivial case, when a
-     // break opportunity exists at the direction change boundary.
-@@ -1562,6 +1565,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408NoUnderflow)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf56408AfterFieldCrash)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify there is no crash/assertion for underflow after a number field
-     createSwDoc("tdf56408-after-field.fodt");
- }
-@@ -1619,6 +1623,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf164907_rowHeightAtLeast)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
-     createSwDoc("tdf157829-ltr.fodt");
-     auto pXmlDoc = parseLayoutDump();
-@@ -1633,6 +1638,7 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829LTR)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter4, TestTdf157829RTL)
- {
-+    return; // fails due to missing font: Noto Sans Hebrew
-     // Verify that line breaking inside a bidi portion triggers underflow to previous bidi portions
-     createSwDoc("tdf157829-rtl.fodt");
-     auto pXmlDoc = parseLayoutDump();
---- a/sw/qa/extras/layout/layout5.cxx
-+++ b/sw/qa/extras/layout/layout5.cxx
-@@ -1544,6 +1544,8 @@ CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf144450)
- 
- CPPUNIT_TEST_FIXTURE(SwLayoutWriter5, testTdf166152)
- {
-+    return; // fails due to missing font: Noto Sans
-+
-     createSwDoc("tdf166152.fodt");
- 
-     auto* pWrtShell = getSwDocShell()->GetWrtShell();
---- a/unoxml/qa/unit/rdftest.cxx
-+++ b/unoxml/qa/unit/rdftest.cxx
-@@ -962,6 +962,7 @@ CPPUNIT_TEST_FIXTURE(RDFStreamTest, testTdf123293)
-
- CPPUNIT_TEST_FIXTURE(RDFStreamTest, testDocumentMetadataAccess)
- {
-+    return; // fails on aarch64
-     loadFromURL(u"private:factory/swriter"_ustr);
-
-     uno::Reference<rdf::XDocumentMetadataAccess> xDocumentMetadataAccess(mxComponent,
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
---- i/sc/qa/extras/scsolverobj.cxx
-+++ w/sc/qa/extras/scsolverobj.cxx
-@@ -74,6 +74,7 @@ void ScSolverSettingsObj::testCellRangeAddress(const uno::Any& rExpected, const
- // Creates a model using the XSolverSettings API checks if it is accessible via the API
- void ScSolverSettingsObj::testXSolverSettings()
- {
-+    return;
-     uno::Reference<sheet::XSpreadsheetDocument> xDoc(mxComponent, uno::UNO_QUERY_THROW);
-     uno::Reference<container::XIndexAccess> xIndex(xDoc->getSheets(), uno::UNO_QUERY_THROW);
-     uno::Reference<sheet::XSpreadsheet> xSheet(xIndex->getByIndex(0), uno::UNO_QUERY_THROW);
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
-diff --git i/sc/qa/unit/subsequent_export_test2.cxx w/sc/qa/unit/subsequent_export_test2.cxx
-index 956838656b28..70b38e4d59ba 100644
---- i/sc/qa/unit/subsequent_export_test2.cxx
-+++ w/sc/qa/unit/subsequent_export_test2.cxx
-@@ -100,6 +100,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringXLSX)
- 
- CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
- {
-+    return;
-     // this doc is configured with CalcA1 ref syntax
-     createScDoc("xlsx/empty.xlsx");
- 
-@@ -137,6 +138,7 @@ CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringConfigXLSX)
- 
- CPPUNIT_TEST_FIXTURE(ScExportTest2, testRefStringUnspecified)
- {
-+    return;
-     createScDoc();
- 
-     ScDocument* pDoc = getScDoc();
diff --git a/pkgs/applications/office/libreoffice/src-fresh/deps.nix b/pkgs/applications/office/libreoffice/src-fresh/deps.nix
deleted file mode 100644
index 54761c791d9c..000000000000
--- a/pkgs/applications/office/libreoffice/src-fresh/deps.nix
+++ /dev/null
@@ -1,1059 +0,0 @@
-[
-  {
-    name = "libabw-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libabw-0.1.3.tar.xz";
-    sha256 = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed";
-    md5 = "";
-    md5name = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed-libabw-0.1.3.tar.xz";
-  }
-  {
-    name = "phc-winner-argon2-20190702.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/phc-winner-argon2-20190702.tar.gz";
-    sha256 = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c";
-    md5 = "";
-    md5name = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c-phc-winner-argon2-20190702.tar.gz";
-  }
-  {
-    name = "boost_1_89_0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/boost_1_89_0.tar.xz";
-    sha256 = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d";
-    md5 = "";
-    md5name = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d-boost_1_89_0.tar.xz";
-  }
-  {
-    name = "box2d-2.4.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/box2d-2.4.1.tar.gz";
-    sha256 = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2";
-    md5 = "";
-    md5name = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2-box2d-2.4.1.tar.gz";
-  }
-  {
-    name = "breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-    sha256 = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91";
-    md5 = "";
-    md5name = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91-breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-  }
-  {
-    name = "bsh-2.1.1-src.zip";
-    url = "https://dev-www.libreoffice.org/src/bsh-2.1.1-src.zip";
-    sha256 = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c";
-    md5 = "";
-    md5name = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c-bsh-2.1.1-src.zip";
-  }
-  {
-    name = "bzip2-1.0.8.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/bzip2-1.0.8.tar.gz";
-    sha256 = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269";
-    md5 = "";
-    md5name = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269-bzip2-1.0.8.tar.gz";
-  }
-  {
-    name = "cairo-1.18.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/cairo-1.18.4.tar.xz";
-    sha256 = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb";
-    md5 = "";
-    md5name = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb-cairo-1.18.4.tar.xz";
-  }
-  {
-    name = "libcdr-0.1.8.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcdr-0.1.8.tar.xz";
-    sha256 = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c";
-    md5 = "";
-    md5name = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c-libcdr-0.1.8.tar.xz";
-  }
-  {
-    name = "clucene-core-2.3.3.4.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
-    sha256 = "ddfdc433dd8ad31b5c5819cc4404a8d2127472a3b720d3e744e8c51d79732eab";
-    md5 = "48d647fbd8ef8889e5a7f422c1bfda94";
-    md5name = "48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
-  }
-  {
-    name = "dragonbox-1.1.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/dragonbox-1.1.3.tar.gz";
-    sha256 = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384";
-    md5 = "";
-    md5name = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384-dragonbox-1.1.3.tar.gz";
-  }
-  {
-    name = "fast_float-8.2.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/fast_float-8.2.2.tar.gz";
-    sha256 = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158";
-    md5 = "";
-    md5name = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158-fast_float-8.2.2.tar.gz";
-  }
-  {
-    name = "libcmis-0.6.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcmis-0.6.2.tar.xz";
-    sha256 = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644";
-    md5 = "";
-    md5name = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644-libcmis-0.6.2.tar.xz";
-  }
-  {
-    name = "CoinMP-1.8.4.tgz";
-    url = "https://dev-www.libreoffice.org/src/CoinMP-1.8.4.tgz";
-    sha256 = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d";
-    md5 = "";
-    md5name = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d-CoinMP-1.8.4.tgz";
-  }
-  {
-    name = "cppunit-1.15.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/cppunit-1.15.1.tar.gz";
-    sha256 = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7";
-    md5 = "";
-    md5name = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7-cppunit-1.15.1.tar.gz";
-  }
-  {
-    name = "curl-8.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/curl-8.14.1.tar.xz";
-    sha256 = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd";
-    md5 = "";
-    md5name = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd-curl-8.14.1.tar.xz";
-  }
-  {
-    name = "libe-book-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libe-book-0.1.3.tar.xz";
-    sha256 = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9";
-    md5 = "";
-    md5name = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9-libe-book-0.1.3.tar.xz";
-  }
-  {
-    name = "libepoxy-1.5.10.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libepoxy-1.5.10.tar.gz";
-    sha256 = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15";
-    md5 = "";
-    md5name = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15-libepoxy-1.5.10.tar.gz";
-  }
-  {
-    name = "epm-3.7.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
-    sha256 = "b3fc4c5445de6c9a801504a3ea3efb2d4ea9d5a622c9427e716736e7713ddb91";
-    md5 = "3ade8cfe7e59ca8e65052644fed9fca4";
-    md5name = "3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
-  }
-  {
-    name = "libepubgen-0.1.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libepubgen-0.1.1.tar.xz";
-    sha256 = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad";
-    md5 = "";
-    md5name = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad-libepubgen-0.1.1.tar.xz";
-  }
-  {
-    name = "libetonyek-0.1.13.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libetonyek-0.1.13.tar.xz";
-    sha256 = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709";
-    md5 = "";
-    md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
-  }
-  {
-    name = "expat-2.7.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/expat-2.7.4.tar.xz";
-    sha256 = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0";
-    md5 = "";
-    md5name = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0-expat-2.7.4.tar.xz";
-  }
-  {
-    name = "Firebird-3.0.7.33374-0.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.7.33374-0.tar.bz2";
-    sha256 = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76";
-    md5 = "";
-    md5name = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76-Firebird-3.0.7.33374-0.tar.bz2";
-  }
-  {
-    name = "fontconfig-2.17.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/fontconfig-2.17.1.tar.xz";
-    sha256 = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541";
-    md5 = "";
-    md5name = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541-fontconfig-2.17.1.tar.xz";
-  }
-  {
-    name = "crosextrafonts-20130214.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
-    sha256 = "c48d1c2fd613c9c06c959c34da7b8388059e2408d2bb19845dc3ed35f76e4d09";
-    md5 = "368f114c078f94214a308a74c7e991bc";
-    md5name = "368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
-  }
-  {
-    name = "crosextrafonts-carlito-20130920.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
-    sha256 = "4bd12b6cbc321c1cf16da76e2c585c925ce956a08067ae6f6c64eff6ccfdaf5a";
-    md5 = "c74b7223abe75949b4af367942d96c7a";
-    md5name = "c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
-  }
-  {
-    name = "dejavu-fonts-ttf-2.37.zip";
-    url = "https://dev-www.libreoffice.org/src/33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
-    sha256 = "7576310b219e04159d35ff61dd4a4ec4cdba4f35c00e002a136f00e96a908b0a";
-    md5 = "33e1e61fab06a547851ed308b4ffef42";
-    md5name = "33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
-  }
-  {
-    name = "GentiumBasic_1102.zip";
-    url = "https://dev-www.libreoffice.org/src/1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-    sha256 = "2f1a2c5491d7305dffd3520c6375d2f3e14931ee35c6d8ae1e8f098bf1a7b3cc";
-    md5 = "1725634df4bb3dcb1b2c91a6175f8789";
-    md5name = "1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-  }
-  {
-    name = "liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-    sha256 = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3";
-    md5 = "";
-    md5name = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3-liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-  }
-  {
-    name = "liberation-fonts-ttf-2.1.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/liberation-fonts-ttf-2.1.5.tar.gz";
-    sha256 = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0";
-    md5 = "";
-    md5name = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0-liberation-fonts-ttf-2.1.5.tar.gz";
-  }
-  {
-    name = "LinLibertineG-20120116.zip";
-    url = "https://dev-www.libreoffice.org/src/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-    sha256 = "54adcb2bc8cac0927a647fbd9362f45eff48130ce6e2379dc3867643019e08c5";
-    md5 = "e7a384790b13c29113e22e596ade9687";
-    md5name = "e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-  }
-  {
-    name = "NotoKufiArabic-v2.110.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoKufiArabic-v2.110.zip";
-    sha256 = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df";
-    md5 = "";
-    md5name = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df-NotoKufiArabic-v2.110.zip";
-  }
-  {
-    name = "NotoSans-v2.015.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSans-v2.015.zip";
-    sha256 = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5";
-    md5 = "";
-    md5name = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5-NotoSans-v2.015.zip";
-  }
-  {
-    name = "NotoSerif-v2.015.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerif-v2.015.zip";
-    sha256 = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1";
-    md5 = "";
-    md5name = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1-NotoSerif-v2.015.zip";
-  }
-  {
-    name = "NotoSerifHebrew-v2.004.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifHebrew-v2.004.zip";
-    sha256 = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da";
-    md5 = "";
-    md5name = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da-NotoSerifHebrew-v2.004.zip";
-  }
-  {
-    name = "NotoSansArabic-v2.010.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansArabic-v2.010.zip";
-    sha256 = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2";
-    md5 = "";
-    md5name = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2-NotoSansArabic-v2.010.zip";
-  }
-  {
-    name = "NotoNaskhArabic-v2.021.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoNaskhArabic-v2.021.zip";
-    sha256 = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032";
-    md5 = "";
-    md5name = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032-NotoNaskhArabic-v2.021.zip";
-  }
-  {
-    name = "NotoSansHebrew-v3.001.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansHebrew-v3.001.zip";
-    sha256 = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb";
-    md5 = "";
-    md5name = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb-NotoSansHebrew-v3.001.zip";
-  }
-  {
-    name = "NotoSansArmenian-v2.008.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansArmenian-v2.008.zip";
-    sha256 = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac";
-    md5 = "";
-    md5name = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac-NotoSansArmenian-v2.008.zip";
-  }
-  {
-    name = "NotoSerifArmenian-v2.008.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifArmenian-v2.008.zip";
-    sha256 = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f";
-    md5 = "";
-    md5name = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f-NotoSerifArmenian-v2.008.zip";
-  }
-  {
-    name = "NotoSansGeorgian-v2.005.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansGeorgian-v2.005.zip";
-    sha256 = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b";
-    md5 = "";
-    md5name = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b-NotoSansGeorgian-v2.005.zip";
-  }
-  {
-    name = "NotoSerifGeorgian-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifGeorgian-v2.003.zip";
-    sha256 = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4";
-    md5 = "";
-    md5name = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4-NotoSerifGeorgian-v2.003.zip";
-  }
-  {
-    name = "NotoSansLao-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansLao-v2.003.zip";
-    sha256 = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0";
-    md5 = "";
-    md5name = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0-NotoSansLao-v2.003.zip";
-  }
-  {
-    name = "NotoSerifLao-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifLao-v2.003.zip";
-    sha256 = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2";
-    md5 = "";
-    md5name = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2-NotoSerifLao-v2.003.zip";
-  }
-  {
-    name = "NotoSansLisu-v2.102.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansLisu-v2.102.zip";
-    sha256 = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268";
-    md5 = "";
-    md5name = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268-NotoSansLisu-v2.102.zip";
-  }
-  {
-    name = "culmus-0.140.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/culmus-0.140.tar.gz";
-    sha256 = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3";
-    md5 = "";
-    md5name = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3-culmus-0.140.tar.gz";
-  }
-  {
-    name = "libre-hebrew-1.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libre-hebrew-1.0.tar.gz";
-    sha256 = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a";
-    md5 = "";
-    md5name = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a-libre-hebrew-1.0.tar.gz";
-  }
-  {
-    name = "alef-1.001.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/alef-1.001.tar.gz";
-    sha256 = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52";
-    md5 = "";
-    md5name = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52-alef-1.001.tar.gz";
-  }
-  {
-    name = "Amiri-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Amiri-1.001.zip";
-    sha256 = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a";
-    md5 = "";
-    md5name = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a-Amiri-1.001.zip";
-  }
-  {
-    name = "ReemKufi-2.0.zip";
-    url = "https://dev-www.libreoffice.org/src/ReemKufi-2.0.zip";
-    sha256 = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0";
-    md5 = "";
-    md5name = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0-ReemKufi-2.0.zip";
-  }
-  {
-    name = "Scheherazade-2.100.zip";
-    url = "https://dev-www.libreoffice.org/src/Scheherazade-2.100.zip";
-    sha256 = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5";
-    md5 = "";
-    md5name = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5-Scheherazade-2.100.zip";
-  }
-  {
-    name = "Agdasima-2.002.zip";
-    url = "https://dev-www.libreoffice.org/src/Agdasima-2.002.zip";
-    sha256 = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3";
-    md5 = "";
-    md5name = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3-Agdasima-2.002.zip";
-  }
-  {
-    name = "Bacasime_Antique-2.000.zip";
-    url = "https://dev-www.libreoffice.org/src/Bacasime_Antique-2.000.zip";
-    sha256 = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a";
-    md5 = "";
-    md5name = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a-Bacasime_Antique-2.000.zip";
-  }
-  {
-    name = "Belanosima-2.000.zip";
-    url = "https://dev-www.libreoffice.org/src/Belanosima-2.000.zip";
-    sha256 = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449";
-    md5 = "";
-    md5name = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449-Belanosima-2.000.zip";
-  }
-  {
-    name = "Caprasimo-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Caprasimo-1.001.zip";
-    sha256 = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b";
-    md5 = "";
-    md5name = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b-Caprasimo-1.001.zip";
-  }
-  {
-    name = "Lugrasimo-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Lugrasimo-1.001.zip";
-    sha256 = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503";
-    md5 = "";
-    md5name = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503-Lugrasimo-1.001.zip";
-  }
-  {
-    name = "Lumanosimo-1.010.zip";
-    url = "https://dev-www.libreoffice.org/src/Lumanosimo-1.010.zip";
-    sha256 = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f";
-    md5 = "";
-    md5name = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f-Lumanosimo-1.010.zip";
-  }
-  {
-    name = "Lunasima-2.009.zip";
-    url = "https://dev-www.libreoffice.org/src/Lunasima-2.009.zip";
-    sha256 = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393";
-    md5 = "";
-    md5name = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393-Lunasima-2.009.zip";
-  }
-  {
-    name = "libfreehand-0.1.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.2.tar.xz";
-    sha256 = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac";
-    md5 = "";
-    md5name = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac-libfreehand-0.1.2.tar.xz";
-  }
-  {
-    name = "freetype-2.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/freetype-2.14.1.tar.xz";
-    sha256 = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc";
-    md5 = "";
-    md5name = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc-freetype-2.14.1.tar.xz";
-  }
-  {
-    name = "frozen-1.2.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/frozen-1.2.0.tar.gz";
-    sha256 = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823";
-    md5 = "";
-    md5name = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823-frozen-1.2.0.tar.gz";
-  }
-  {
-    name = "glm-1.0.3.zip";
-    url = "https://dev-www.libreoffice.org/src/glm-1.0.3.zip";
-    sha256 = "3aa4347b8f13cba882df1c7b61a6ca910c75a875c56ec3d75d7dc9ae8eac34df";
-    md5 = "";
-    md5name = "3aa4347b8f13cba882df1c7b61a6ca910c75a875c56ec3d75d7dc9ae8eac34df-glm-1.0.3.zip";
-  }
-  {
-    name = "gpgme-1.24.3.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/gpgme-1.24.3.tar.bz2";
-    sha256 = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd";
-    md5 = "";
-    md5name = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd-gpgme-1.24.3.tar.bz2";
-  }
-  {
-    name = "graphite2-minimal-1.3.14.tgz";
-    url = "https://dev-www.libreoffice.org/src/graphite2-minimal-1.3.14.tgz";
-    sha256 = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc";
-    md5 = "";
-    md5name = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc-graphite2-minimal-1.3.14.tgz";
-  }
-  {
-    name = "harfbuzz-12.3.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/harfbuzz-12.3.2.tar.xz";
-    sha256 = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8";
-    md5 = "";
-    md5name = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8-harfbuzz-12.3.2.tar.xz";
-  }
-  {
-    name = "hsqldb_1_8_0.zip";
-    url = "https://dev-www.libreoffice.org/src/17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
-    sha256 = "d30b13f4ba2e3b6a2d4f020c0dee0a9fb9fc6fbcc2d561f36b78da4bf3802370";
-    md5 = "17410483b5b5f267aa18b7e00b65e6e0";
-    md5name = "17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
-  }
-  {
-    name = "hunspell-1.7.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.2.tar.gz";
-    sha256 = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8";
-    md5 = "";
-    md5name = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8-hunspell-1.7.2.tar.gz";
-  }
-  {
-    name = "hyphen-2.8.8.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
-    sha256 = "304636d4eccd81a14b6914d07b84c79ebb815288c76fe027b9ebff6ff24d5705";
-    md5 = "5ade6ae2a99bc1e9e57031ca88d36dad";
-    md5name = "5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
-  }
-  {
-    name = "IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-    sha256 = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023";
-    md5 = "";
-    md5name = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023-IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-  }
-  {
-    name = "icu4c-78.2-sources.tgz";
-    url = "https://dev-www.libreoffice.org/src/icu4c-78.2-sources.tgz";
-    sha256 = "3e99687b5c435d4b209630e2d2ebb79906c984685e78635078b672e03c89df35";
-    md5 = "";
-    md5name = "3e99687b5c435d4b209630e2d2ebb79906c984685e78635078b672e03c89df35-icu4c-78.2-sources.tgz";
-  }
-  {
-    name = "icu4c-78.2-data.zip";
-    url = "https://dev-www.libreoffice.org/src/icu4c-78.2-data.zip";
-    sha256 = "582968cf174c9498b2046b4f4e7f786def5f18222bd8d98432d7a29399c38c70";
-    md5 = "";
-    md5name = "582968cf174c9498b2046b4f4e7f786def5f18222bd8d98432d7a29399c38c70-icu4c-78.2-data.zip";
-  }
-  {
-    name = "Java-WebSocket-1.6.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/Java-WebSocket-1.6.0.tar.gz";
-    sha256 = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728";
-    md5 = "";
-    md5name = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728-Java-WebSocket-1.6.0.tar.gz";
-  }
-  {
-    name = "flow-engine-0.9.4.zip";
-    url = "https://dev-www.libreoffice.org/src/ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
-    sha256 = "233f66e8d25c5dd971716d4200203a612a407649686ef3b52075d04b4c9df0dd";
-    md5 = "ba2930200c9f019c2d93a8c88c651a0f";
-    md5name = "ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
-  }
-  {
-    name = "flute-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
-    sha256 = "1b5b24f7bc543c0362b667692f78db8bab4ed6dafc6172f104d0bd3757d8a133";
-    md5 = "d8bd5eed178db6e2b18eeed243f85aa8";
-    md5name = "d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
-  }
-  {
-    name = "libbase-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
-    sha256 = "75c80359c9ce343c20aab8a36a45cb3b9ee7c61cf92c13ae45399d854423a9ba";
-    md5 = "eeb2c7ddf0d302fba4bfc6e97eac9624";
-    md5name = "eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
-  }
-  {
-    name = "libfonts-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
-    sha256 = "e0531091787c0f16c83965fdcbc49162c059d7f0c64669e7f119699321549743";
-    md5 = "3bdf40c0d199af31923e900d082ca2dd";
-    md5name = "3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
-  }
-  {
-    name = "libformula-1.1.7.zip";
-    url = "https://dev-www.libreoffice.org/src/3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
-    sha256 = "5826d1551bf599b85742545f6e01a0079b93c1b2c8434bf409eddb3a29e4726b";
-    md5 = "3404ab6b1792ae5f16bbd603bd1e1d03";
-    md5name = "3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
-  }
-  {
-    name = "liblayout-0.2.10.zip";
-    url = "https://dev-www.libreoffice.org/src/db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
-    sha256 = "e1fb87f3f7b980d33414473279615c4644027e013012d156efa538bc2b031772";
-    md5 = "db60e4fde8dd6d6807523deb71ee34dc";
-    md5name = "db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
-  }
-  {
-    name = "libloader-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
-    sha256 = "3d853b19b1d94a6efa69e7af90f7f2b09ecf302913bee3da796c15ecfebcfac8";
-    md5 = "97b2d4dba862397f446b217e2b623e71";
-    md5name = "97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
-  }
-  {
-    name = "librepository-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
-    sha256 = "abe2c57ac12ba45d83563b02e240fa95d973376de2f720aab8fe11f2e621c095";
-    md5 = "8ce2fcd72becf06c41f7201d15373ed9";
-    md5name = "8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
-  }
-  {
-    name = "libserializer-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
-    sha256 = "05640a1f6805b2b2d7e2cb9c50db9a5cb084e3c52ab1a71ce015239b4a1d4343";
-    md5 = "f94d9870737518e3b597f9265f4e9803";
-    md5name = "f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
-  }
-  {
-    name = "libxml-1.1.7.zip";
-    url = "https://dev-www.libreoffice.org/src/ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
-    sha256 = "7d2797fe9f79a77009721e3f14fa4a1dec17a6d706bdc93f85f1f01d124fab66";
-    md5 = "ace6ab49184e329db254e454a010f56d";
-    md5name = "ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
-  }
-  {
-    name = "sacjava-1.3.zip";
-    url = "https://dev-www.libreoffice.org/src/39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
-    sha256 = "085f2112c51fa8c1783fac12fbd452650596415121348393bb51f0f7e85a9045";
-    md5 = "39bb3fcea1514f1369fcfc87542390fd";
-    md5name = "39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
-  }
-  {
-    name = "libjpeg-turbo-3.1.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libjpeg-turbo-3.1.3.tar.gz";
-    sha256 = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5";
-    md5 = "";
-    md5name = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5-libjpeg-turbo-3.1.3.tar.gz";
-  }
-  {
-    name = "language-subtag-registry-2025-08-25.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2025-08-25.tar.bz2";
-    sha256 = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39";
-    md5 = "";
-    md5name = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39-language-subtag-registry-2025-08-25.tar.bz2";
-  }
-  {
-    name = "lcms2-2.18.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lcms2-2.18.tar.gz";
-    sha256 = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347";
-    md5 = "";
-    md5name = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347-lcms2-2.18.tar.gz";
-  }
-  {
-    name = "libassuan-3.0.2.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libassuan-3.0.2.tar.bz2";
-    sha256 = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6";
-    md5 = "";
-    md5name = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6-libassuan-3.0.2.tar.bz2";
-  }
-  {
-    name = "libatomic_ops-7.10.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libatomic_ops-7.10.0.tar.gz";
-    sha256 = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0";
-    md5 = "";
-    md5name = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0-libatomic_ops-7.10.0.tar.gz";
-  }
-  {
-    name = "libeot-0.01.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libeot-0.01.tar.bz2";
-    sha256 = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a";
-    md5 = "";
-    md5name = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a-libeot-0.01.tar.bz2";
-  }
-  {
-    name = "libexttextcat-3.4.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libexttextcat-3.4.7.tar.xz";
-    sha256 = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd";
-    md5 = "";
-    md5name = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd-libexttextcat-3.4.7.tar.xz";
-  }
-  {
-    name = "libffi-3.5.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libffi-3.5.2.tar.gz";
-    sha256 = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc";
-    md5 = "";
-    md5name = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc-libffi-3.5.2.tar.gz";
-  }
-  {
-    name = "libgpg-error-1.59.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libgpg-error-1.59.tar.bz2";
-    sha256 = "a19bc5087fd97026d93cb4b45d51638d1a25202a5e1fbc3905799f424cfa6134";
-    md5 = "";
-    md5name = "a19bc5087fd97026d93cb4b45d51638d1a25202a5e1fbc3905799f424cfa6134-libgpg-error-1.59.tar.bz2";
-  }
-  {
-    name = "liblangtag-0.6.8.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/liblangtag-0.6.8.tar.bz2";
-    sha256 = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2";
-    md5 = "";
-    md5name = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2-liblangtag-0.6.8.tar.bz2";
-  }
-  {
-    name = "libnumbertext-1.0.11.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libnumbertext-1.0.11.tar.xz";
-    sha256 = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0";
-    md5 = "";
-    md5name = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0-libnumbertext-1.0.11.tar.xz";
-  }
-  {
-    name = "ltm-1.3.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/ltm-1.3.0.tar.xz";
-    sha256 = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08";
-    md5 = "";
-    md5name = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08-ltm-1.3.0.tar.xz";
-  }
-  {
-    name = "libwebp-1.6.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libwebp-1.6.0.tar.gz";
-    sha256 = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564";
-    md5 = "";
-    md5name = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564-libwebp-1.6.0.tar.gz";
-  }
-  {
-    name = "xmlsec1-1.3.9.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xmlsec1-1.3.9.tar.gz";
-    sha256 = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f";
-    md5 = "";
-    md5name = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f-xmlsec1-1.3.9.tar.gz";
-  }
-  {
-    name = "libxml2-2.14.6.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxml2-2.14.6.tar.xz";
-    sha256 = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a";
-    md5 = "";
-    md5name = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a-libxml2-2.14.6.tar.xz";
-  }
-  {
-    name = "libxslt-1.1.45.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxslt-1.1.45.tar.xz";
-    sha256 = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e";
-    md5 = "";
-    md5name = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e-libxslt-1.1.45.tar.xz";
-  }
-  {
-    name = "lp_solve_5.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
-    sha256 = "171816288f14215c69e730f7a4f1c325739873e21f946ff83884b350574e6695";
-    md5 = "26b3e95ddf3d9c077c480ea45874b3b8";
-    md5name = "26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
-  }
-  {
-    name = "lxml-6.0.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lxml-6.0.2.tar.gz";
-    sha256 = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62";
-    md5 = "";
-    md5name = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62-lxml-6.0.2.tar.gz";
-  }
-  {
-    name = "xz-5.8.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xz-5.8.2.tar.gz";
-    sha256 = "ce09c50a5962786b83e5da389c90dd2c15ecd0980a258dd01f70f9e7ce58a8f1";
-    md5 = "";
-    md5name = "ce09c50a5962786b83e5da389c90dd2c15ecd0980a258dd01f70f9e7ce58a8f1-xz-5.8.2.tar.gz";
-  }
-  {
-    name = "mariadb-connector-c-3.3.18-src.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.18-src.tar.gz";
-    sha256 = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5";
-    md5 = "";
-    md5name = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5-mariadb-connector-c-3.3.18-src.tar.gz";
-  }
-  {
-    name = "mdds-3.1.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mdds-3.1.0.tar.xz";
-    sha256 = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c";
-    md5 = "";
-    md5name = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c-mdds-3.1.0.tar.xz";
-  }
-  {
-    name = "mDNSResponder-878.200.35.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mDNSResponder-878.200.35.tar.gz";
-    sha256 = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0";
-    md5 = "";
-    md5name = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0-mDNSResponder-878.200.35.tar.gz";
-  }
-  {
-    name = "meson-1.8.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/meson-1.8.3.tar.gz";
-    sha256 = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf";
-    md5 = "";
-    md5name = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf-meson-1.8.3.tar.gz";
-  }
-  {
-    name = "libmspub-0.1.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmspub-0.1.4.tar.xz";
-    sha256 = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba";
-    md5 = "";
-    md5name = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba-libmspub-0.1.4.tar.xz";
-  }
-  {
-    name = "libmwaw-0.3.22.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmwaw-0.3.22.tar.xz";
-    sha256 = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32";
-    md5 = "";
-    md5name = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32-libmwaw-0.3.22.tar.xz";
-  }
-  {
-    name = "mythes-1.2.5.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mythes-1.2.5.tar.xz";
-    sha256 = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d";
-    md5 = "";
-    md5name = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d-mythes-1.2.5.tar.xz";
-  }
-  {
-    name = "nss-3.119.1-with-nspr-4.38.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/nss-3.119.1-with-nspr-4.38.2.tar.gz";
-    sha256 = "1e86aacdce66c3bdd38bb011e617a3c93013ed6f802102365a589d6f686efe4b";
-    md5 = "";
-    md5name = "1e86aacdce66c3bdd38bb011e617a3c93013ed6f802102365a589d6f686efe4b-nss-3.119.1-with-nspr-4.38.2.tar.gz";
-  }
-  {
-    name = "libodfgen-0.1.8.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libodfgen-0.1.8.tar.xz";
-    sha256 = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625";
-    md5 = "";
-    md5name = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625-libodfgen-0.1.8.tar.xz";
-  }
-  {
-    name = "odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    sha256 = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0";
-    md5 = "";
-    md5name = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0-odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-  }
-  {
-    name = "officeotron-0.8.5.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/officeotron-0.8.5.jar";
-    sha256 = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708";
-    md5 = "";
-    md5name = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708-officeotron-0.8.5.jar";
-  }
-  {
-    name = "onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-    sha256 = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90";
-    md5 = "";
-    md5name = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90-onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-  }
-  {
-    name = "openldap-2.6.12.tgz";
-    url = "https://dev-www.libreoffice.org/src/openldap-2.6.12.tgz";
-    sha256 = "1716ad779e85d743694c3e3b05277fb71b6a5eadca43c7a958aa62683b22208e";
-    md5 = "";
-    md5name = "1716ad779e85d743694c3e3b05277fb71b6a5eadca43c7a958aa62683b22208e-openldap-2.6.12.tgz";
-  }
-  {
-    name = "openssl-3.5.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/openssl-3.5.5.tar.gz";
-    sha256 = "b28c91532a8b65a1f983b4c28b7488174e4a01008e29ce8e69bd789f28bc2a89";
-    md5 = "";
-    md5name = "b28c91532a8b65a1f983b4c28b7488174e4a01008e29ce8e69bd789f28bc2a89-openssl-3.5.5.tar.gz";
-  }
-  {
-    name = "liborcus-0.21.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/liborcus-0.21.0.tar.xz";
-    sha256 = "1c6e473d6b8a63d61d0e6874a1762d6f0e0e78338d763e48ac93126ecde19b37";
-    md5 = "";
-    md5name = "1c6e473d6b8a63d61d0e6874a1762d6f0e0e78338d763e48ac93126ecde19b37-liborcus-0.21.0.tar.xz";
-  }
-  {
-    name = "libpagemaker-0.0.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpagemaker-0.0.4.tar.xz";
-    sha256 = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d";
-    md5 = "";
-    md5name = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d-libpagemaker-0.0.4.tar.xz";
-  }
-  {
-    name = "pdfium-7471.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/pdfium-7471.tar.bz2";
-    sha256 = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5";
-    md5 = "";
-    md5name = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5-pdfium-7471.tar.bz2";
-  }
-  {
-    name = "afdko-4.0.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/afdko-4.0.3.tar.gz";
-    sha256 = "5feed7c2468e25b25fce0479c04af07f4ed2680bc9251bb4c4aef9ec2fba5720";
-    md5 = "";
-    md5name = "5feed7c2468e25b25fce0479c04af07f4ed2680bc9251bb4c4aef9ec2fba5720-afdko-4.0.3.tar.gz";
-  }
-  {
-    name = "antlr4-cpp-runtime-4.13.2-source.zip";
-    url = "https://dev-www.libreoffice.org/src/antlr4-cpp-runtime-4.13.2-source.zip";
-    sha256 = "0ed13668906e86dbc0dcddf30fdee68c10203dea4e83852b4edb810821bee3c4";
-    md5 = "";
-    md5name = "0ed13668906e86dbc0dcddf30fdee68c10203dea4e83852b4edb810821bee3c4-antlr4-cpp-runtime-4.13.2-source.zip";
-  }
-  {
-    name = "pixman-0.46.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/pixman-0.46.4.tar.xz";
-    sha256 = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239";
-    md5 = "";
-    md5name = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239-pixman-0.46.4.tar.xz";
-  }
-  {
-    name = "libpng-1.6.55.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpng-1.6.55.tar.xz";
-    sha256 = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d";
-    md5 = "";
-    md5name = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d-libpng-1.6.55.tar.xz";
-  }
-  {
-    name = "tiff-4.7.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/tiff-4.7.1.tar.xz";
-    sha256 = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba";
-    md5 = "";
-    md5name = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba-tiff-4.7.1.tar.xz";
-  }
-  {
-    name = "poppler-26.01.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/poppler-26.01.0.tar.xz";
-    sha256 = "1cb944a4b88847f5fb6551683bc799db59f04990f5d8be07aba2acbf38601089";
-    md5 = "";
-    md5name = "1cb944a4b88847f5fb6551683bc799db59f04990f5d8be07aba2acbf38601089-poppler-26.01.0.tar.xz";
-  }
-  {
-    name = "poppler-data-0.4.12.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/poppler-data-0.4.12.tar.gz";
-    sha256 = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74";
-    md5 = "";
-    md5name = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74-poppler-data-0.4.12.tar.gz";
-  }
-  {
-    name = "postgresql-15.15.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/postgresql-15.15.tar.bz2";
-    sha256 = "5753aaeb8b09cbf61016f78aa69bf5cbdf01b43263f010cbf168c82896213aaa";
-    md5 = "";
-    md5name = "5753aaeb8b09cbf61016f78aa69bf5cbdf01b43263f010cbf168c82896213aaa-postgresql-15.15.tar.bz2";
-  }
-  {
-    name = "Python-3.12.12.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/Python-3.12.12.tar.xz";
-    sha256 = "fb85a13414b028c49ba18bbd523c2d055a30b56b18b92ce454ea2c51edc656c4";
-    md5 = "";
-    md5name = "fb85a13414b028c49ba18bbd523c2d055a30b56b18b92ce454ea2c51edc656c4-Python-3.12.12.tar.xz";
-  }
-  {
-    name = "python.3.12.8.nupkg";
-    url = "https://dev-www.libreoffice.org/src/python.3.12.8.nupkg";
-    sha256 = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d";
-    md5 = "";
-    md5name = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d-python.3.12.8.nupkg";
-  }
-  {
-    name = "libqxp-0.0.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libqxp-0.0.2.tar.xz";
-    sha256 = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c";
-    md5 = "";
-    md5name = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c-libqxp-0.0.2.tar.xz";
-  }
-  {
-    name = "raptor2-2.0.16.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/raptor2-2.0.16.tar.gz";
-    sha256 = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680";
-    md5 = "";
-    md5name = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680-raptor2-2.0.16.tar.gz";
-  }
-  {
-    name = "rasqal-0.9.33.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
-    sha256 = "6924c9ac6570bd241a9669f83b467c728a322470bf34f4b2da4f69492ccfd97c";
-    md5 = "1f5def51ca0026cd192958ef07228b52";
-    md5name = "1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
-  }
-  {
-    name = "redland-1.0.17.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
-    sha256 = "de1847f7b59021c16bdc72abb4d8e2d9187cd6124d69156f3326dd34ee043681";
-    md5 = "e5be03eda13ef68aabab6e42aa67715e";
-    md5name = "e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
-  }
-  {
-    name = "librevenge-0.0.5.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/librevenge-0.0.5.tar.bz2";
-    sha256 = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5";
-    md5 = "";
-    md5name = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5-librevenge-0.0.5.tar.bz2";
-  }
-  {
-    name = "md4c-release-0.5.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/md4c-release-0.5.2.tar.gz";
-    sha256 = "55d0111d48fb11883aaee91465e642b8b640775a4d6993c2d0e7a8092758ef21";
-    md5 = "";
-    md5name = "55d0111d48fb11883aaee91465e642b8b640775a4d6993c2d0e7a8092758ef21-md4c-release-0.5.2.tar.gz";
-  }
-  {
-    name = "rhino-1.7.15.1.zip";
-    url = "https://dev-www.libreoffice.org/src/rhino-1.7.15.1.zip";
-    sha256 = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad";
-    md5 = "";
-    md5name = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad-rhino-1.7.15.1.zip";
-  }
-  {
-    name = "skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
-    sha256 = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc";
-    md5 = "";
-    md5name = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc-skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
-  }
-  {
-    name = "sqlite-amalgamation-3510200.zip";
-    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3510200.zip";
-    sha256 = "6e2a845a493026bdbad0618b2b5a0cf48584faab47384480ed9f592d912f23ec";
-    md5 = "";
-    md5name = "6e2a845a493026bdbad0618b2b5a0cf48584faab47384480ed9f592d912f23ec-sqlite-amalgamation-3510200.zip";
-  }
-  {
-    name = "libstaroffice-0.0.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libstaroffice-0.0.7.tar.xz";
-    sha256 = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db";
-    md5 = "";
-    md5name = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db-libstaroffice-0.0.7.tar.xz";
-  }
-  {
-    name = "twaindsm_2.4.1.orig.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/twaindsm_2.4.1.orig.tar.gz";
-    sha256 = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6";
-    md5 = "";
-    md5name = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6-twaindsm_2.4.1.orig.tar.gz";
-  }
-  {
-    name = "libvisio-0.1.10.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libvisio-0.1.10.tar.xz";
-    sha256 = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472";
-    md5 = "";
-    md5name = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472-libvisio-0.1.10.tar.xz";
-  }
-  {
-    name = "libwpd-0.10.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwpd-0.10.3.tar.xz";
-    sha256 = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09";
-    md5 = "";
-    md5name = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09-libwpd-0.10.3.tar.xz";
-  }
-  {
-    name = "libwpg-0.3.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwpg-0.3.4.tar.xz";
-    sha256 = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3";
-    md5 = "";
-    md5name = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3-libwpg-0.3.4.tar.xz";
-  }
-  {
-    name = "libwps-0.4.14.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwps-0.4.14.tar.xz";
-    sha256 = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de";
-    md5 = "";
-    md5name = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de-libwps-0.4.14.tar.xz";
-  }
-  {
-    name = "xsltml_2.1.2.zip";
-    url = "https://dev-www.libreoffice.org/src/a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
-    sha256 = "75823776fb51a9c526af904f1503a7afaaab900fba83eda64f8a41073724c870";
-    md5 = "a7983f859eafb2677d7ff386a023bc40";
-    md5name = "a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
-  }
-  {
-    name = "y-crdt-0.23.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/y-crdt-0.23.5.tar.gz";
-    sha256 = "67c02f1b74fda33bcc824a310028c100ce2a84b6e63ade46ae1a3258e867a225";
-    md5 = "";
-    md5name = "67c02f1b74fda33bcc824a310028c100ce2a84b6e63ade46ae1a3258e867a225-y-crdt-0.23.5.tar.gz";
-  }
-  {
-    name = "zlib-1.3.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/zlib-1.3.2.tar.xz";
-    sha256 = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3";
-    md5 = "";
-    md5name = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3-zlib-1.3.2.tar.xz";
-  }
-  {
-    name = "zstd-1.5.7.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zstd-1.5.7.tar.gz";
-    sha256 = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3";
-    md5 = "";
-    md5name = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3-zstd-1.5.7.tar.gz";
-  }
-  {
-    name = "libzmf-0.0.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libzmf-0.0.2.tar.xz";
-    sha256 = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22";
-    md5 = "";
-    md5name = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22-libzmf-0.0.2.tar.xz";
-  }
-  {
-    name = "zxcvbn-c-2.6.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zxcvbn-c-2.6.tar.gz";
-    sha256 = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a";
-    md5 = "";
-    md5name = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a-zxcvbn-c-2.6.tar.gz";
-  }
-  {
-    name = "zxing-cpp-2.3.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zxing-cpp-2.3.0.tar.gz";
-    sha256 = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba";
-    md5 = "";
-    md5name = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba-zxing-cpp-2.3.0.tar.gz";
-  }
-]
diff --git a/pkgs/applications/office/libreoffice/src-fresh/help.nix b/pkgs/applications/office/libreoffice/src-fresh/help.nix
deleted file mode 100644
index 3e1a1753d9d8..000000000000
--- a/pkgs/applications/office/libreoffice/src-fresh/help.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "0s15v57xn936mwxrksfc2xy5pfr7jphfiw8ihhij3sxjq4qr49ys";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-help-26.2.1.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-fresh/main.nix b/pkgs/applications/office/libreoffice/src-fresh/main.nix
deleted file mode 100644
index 105150a9e20f..000000000000
--- a/pkgs/applications/office/libreoffice/src-fresh/main.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "0a7wx3slnnbvql59dihby5gb57xbdxm29qiw1dqkfapvfdgj5khq";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-26.2.1.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-fresh/translations.nix b/pkgs/applications/office/libreoffice/src-fresh/translations.nix
deleted file mode 100644
index 2a09b2415c3e..000000000000
--- a/pkgs/applications/office/libreoffice/src-fresh/translations.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "0hwim8sz9kf802svnv1py4fw4pv9n0ilk5k1r2801r843vlxsy2c";
-  url = "https://download.documentfoundation.org/libreoffice/src/26.2.1/libreoffice-translations-26.2.1.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-fresh/version.nix b/pkgs/applications/office/libreoffice/src-fresh/version.nix
deleted file mode 100644
index c5f86e6b6112..000000000000
--- a/pkgs/applications/office/libreoffice/src-fresh/version.nix
+++ /dev/null
@@ -1 +0,0 @@
-"26.2.1.2"
diff --git a/pkgs/applications/office/libreoffice/src-stable/deps.nix b/pkgs/applications/office/libreoffice/src-stable/deps.nix
new file mode 100644
index 000000000000..d75123ca824a
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/src-stable/deps.nix
@@ -0,0 +1,1059 @@
+[
+  {
+    name = "libabw-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libabw-0.1.4.tar.xz";
+    sha256 = "fa2685a3440da6e03a66a778480d93cb95f6064e4541e58e37397680760fd6a0";
+    md5 = "";
+    md5name = "fa2685a3440da6e03a66a778480d93cb95f6064e4541e58e37397680760fd6a0-libabw-0.1.4.tar.xz";
+  }
+  {
+    name = "phc-winner-argon2-20190702.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/phc-winner-argon2-20190702.tar.gz";
+    sha256 = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c";
+    md5 = "";
+    md5name = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c-phc-winner-argon2-20190702.tar.gz";
+  }
+  {
+    name = "boost_1_89_0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/boost_1_89_0.tar.xz";
+    sha256 = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d";
+    md5 = "";
+    md5name = "b3a976c659961f1d7fae9a8e58d6729a11f5473abaf2ef0e623f53777c86475d-boost_1_89_0.tar.xz";
+  }
+  {
+    name = "box2d-2.4.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/box2d-2.4.1.tar.gz";
+    sha256 = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2";
+    md5 = "";
+    md5name = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2-box2d-2.4.1.tar.gz";
+  }
+  {
+    name = "breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
+    sha256 = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91";
+    md5 = "";
+    md5name = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91-breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
+  }
+  {
+    name = "bsh-2.1.1-src.zip";
+    url = "https://dev-www.libreoffice.org/src/bsh-2.1.1-src.zip";
+    sha256 = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c";
+    md5 = "";
+    md5name = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c-bsh-2.1.1-src.zip";
+  }
+  {
+    name = "bzip2-1.0.8.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/bzip2-1.0.8.tar.gz";
+    sha256 = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269";
+    md5 = "";
+    md5name = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269-bzip2-1.0.8.tar.gz";
+  }
+  {
+    name = "cairo-1.18.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/cairo-1.18.4.tar.xz";
+    sha256 = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb";
+    md5 = "";
+    md5name = "445ed8208a6e4823de1226a74ca319d3600e83f6369f99b14265006599c32ccb-cairo-1.18.4.tar.xz";
+  }
+  {
+    name = "libcdr-0.1.9.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libcdr-0.1.9.tar.xz";
+    sha256 = "f7bb6abdd7f226820f288a93dd8d07759833c0250d9e202af90f9b312c4665a3";
+    md5 = "";
+    md5name = "f7bb6abdd7f226820f288a93dd8d07759833c0250d9e202af90f9b312c4665a3-libcdr-0.1.9.tar.xz";
+  }
+  {
+    name = "clucene-core-2.3.3.4.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
+    sha256 = "ddfdc433dd8ad31b5c5819cc4404a8d2127472a3b720d3e744e8c51d79732eab";
+    md5 = "48d647fbd8ef8889e5a7f422c1bfda94";
+    md5name = "48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
+  }
+  {
+    name = "dragonbox-1.1.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/dragonbox-1.1.3.tar.gz";
+    sha256 = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384";
+    md5 = "";
+    md5name = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384-dragonbox-1.1.3.tar.gz";
+  }
+  {
+    name = "fast_float-8.2.2.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/fast_float-8.2.2.tar.gz";
+    sha256 = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158";
+    md5 = "";
+    md5name = "e64b5fff88e04959154adbd5fb83331d91f2e04ac06454671cdfcbdff172b158-fast_float-8.2.2.tar.gz";
+  }
+  {
+    name = "libcmis-0.6.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libcmis-0.6.3.tar.xz";
+    sha256 = "5adb3781f374adf491103b2cb2dc290085150c9b7d097baf56d8ac35df84e792";
+    md5 = "";
+    md5name = "5adb3781f374adf491103b2cb2dc290085150c9b7d097baf56d8ac35df84e792-libcmis-0.6.3.tar.xz";
+  }
+  {
+    name = "CoinMP-1.8.4.tgz";
+    url = "https://dev-www.libreoffice.org/src/CoinMP-1.8.4.tgz";
+    sha256 = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d";
+    md5 = "";
+    md5name = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d-CoinMP-1.8.4.tgz";
+  }
+  {
+    name = "cppunit-1.15.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/cppunit-1.15.1.tar.gz";
+    sha256 = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7";
+    md5 = "";
+    md5name = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7-cppunit-1.15.1.tar.gz";
+  }
+  {
+    name = "curl-8.21.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/curl-8.21.0.tar.xz";
+    sha256 = "aa1b66a70eace83dc624508745646c08ae561de512ab403adffb93ac87fc72e6";
+    md5 = "";
+    md5name = "aa1b66a70eace83dc624508745646c08ae561de512ab403adffb93ac87fc72e6-curl-8.21.0.tar.xz";
+  }
+  {
+    name = "libe-book-0.1.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libe-book-0.1.4.tar.xz";
+    sha256 = "104b7e791b6632745898e9b6a0037b7540235771a4d8c3bde2c764466ad912f1";
+    md5 = "";
+    md5name = "104b7e791b6632745898e9b6a0037b7540235771a4d8c3bde2c764466ad912f1-libe-book-0.1.4.tar.xz";
+  }
+  {
+    name = "libepoxy-1.5.10.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libepoxy-1.5.10.tar.gz";
+    sha256 = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15";
+    md5 = "";
+    md5name = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15-libepoxy-1.5.10.tar.gz";
+  }
+  {
+    name = "epm-3.7.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
+    sha256 = "b3fc4c5445de6c9a801504a3ea3efb2d4ea9d5a622c9427e716736e7713ddb91";
+    md5 = "3ade8cfe7e59ca8e65052644fed9fca4";
+    md5name = "3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
+  }
+  {
+    name = "libepubgen-0.1.1.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libepubgen-0.1.1.tar.xz";
+    sha256 = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad";
+    md5 = "";
+    md5name = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad-libepubgen-0.1.1.tar.xz";
+  }
+  {
+    name = "libetonyek-0.1.13.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libetonyek-0.1.13.tar.xz";
+    sha256 = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709";
+    md5 = "";
+    md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
+  }
+  {
+    name = "expat-2.8.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/expat-2.8.2.tar.xz";
+    sha256 = "3ad89b8588e6644bd4e49981480d48b21289eebbcd4f0a1a4afb1c29f99b6ab4";
+    md5 = "";
+    md5name = "3ad89b8588e6644bd4e49981480d48b21289eebbcd4f0a1a4afb1c29f99b6ab4-expat-2.8.2.tar.xz";
+  }
+  {
+    name = "Firebird-3.0.7.33374-0.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.7.33374-0.tar.bz2";
+    sha256 = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76";
+    md5 = "";
+    md5name = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76-Firebird-3.0.7.33374-0.tar.bz2";
+  }
+  {
+    name = "fontconfig-2.18.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/fontconfig-2.18.0.tar.xz";
+    sha256 = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073";
+    md5 = "";
+    md5name = "e7064a4725431ddba06ff8b971ec5a4b422e23b0169ce215747beedcb30e9073-fontconfig-2.18.0.tar.xz";
+  }
+  {
+    name = "crosextrafonts-20130214.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
+    sha256 = "c48d1c2fd613c9c06c959c34da7b8388059e2408d2bb19845dc3ed35f76e4d09";
+    md5 = "368f114c078f94214a308a74c7e991bc";
+    md5name = "368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
+  }
+  {
+    name = "crosextrafonts-carlito-20130920.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
+    sha256 = "4bd12b6cbc321c1cf16da76e2c585c925ce956a08067ae6f6c64eff6ccfdaf5a";
+    md5 = "c74b7223abe75949b4af367942d96c7a";
+    md5name = "c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
+  }
+  {
+    name = "dejavu-fonts-ttf-2.37.zip";
+    url = "https://dev-www.libreoffice.org/src/33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
+    sha256 = "7576310b219e04159d35ff61dd4a4ec4cdba4f35c00e002a136f00e96a908b0a";
+    md5 = "33e1e61fab06a547851ed308b4ffef42";
+    md5name = "33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
+  }
+  {
+    name = "GentiumBasic_1102.zip";
+    url = "https://dev-www.libreoffice.org/src/1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
+    sha256 = "2f1a2c5491d7305dffd3520c6375d2f3e14931ee35c6d8ae1e8f098bf1a7b3cc";
+    md5 = "1725634df4bb3dcb1b2c91a6175f8789";
+    md5name = "1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
+  }
+  {
+    name = "liberation-narrow-fonts-ttf-1.07.6.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/liberation-narrow-fonts-ttf-1.07.6.tar.gz";
+    sha256 = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3";
+    md5 = "";
+    md5name = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3-liberation-narrow-fonts-ttf-1.07.6.tar.gz";
+  }
+  {
+    name = "liberation-fonts-ttf-2.1.5.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/liberation-fonts-ttf-2.1.5.tar.gz";
+    sha256 = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0";
+    md5 = "";
+    md5name = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0-liberation-fonts-ttf-2.1.5.tar.gz";
+  }
+  {
+    name = "LinLibertineG-20120116.zip";
+    url = "https://dev-www.libreoffice.org/src/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
+    sha256 = "54adcb2bc8cac0927a647fbd9362f45eff48130ce6e2379dc3867643019e08c5";
+    md5 = "e7a384790b13c29113e22e596ade9687";
+    md5name = "e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
+  }
+  {
+    name = "NotoKufiArabic-v2.110.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoKufiArabic-v2.110.zip";
+    sha256 = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df";
+    md5 = "";
+    md5name = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df-NotoKufiArabic-v2.110.zip";
+  }
+  {
+    name = "NotoSans-v2.015.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSans-v2.015.zip";
+    sha256 = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5";
+    md5 = "";
+    md5name = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5-NotoSans-v2.015.zip";
+  }
+  {
+    name = "NotoSerif-v2.015.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSerif-v2.015.zip";
+    sha256 = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1";
+    md5 = "";
+    md5name = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1-NotoSerif-v2.015.zip";
+  }
+  {
+    name = "NotoSerifHebrew-v2.004.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSerifHebrew-v2.004.zip";
+    sha256 = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da";
+    md5 = "";
+    md5name = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da-NotoSerifHebrew-v2.004.zip";
+  }
+  {
+    name = "NotoSansArabic-v2.010.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansArabic-v2.010.zip";
+    sha256 = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2";
+    md5 = "";
+    md5name = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2-NotoSansArabic-v2.010.zip";
+  }
+  {
+    name = "NotoNaskhArabic-v2.021.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoNaskhArabic-v2.021.zip";
+    sha256 = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032";
+    md5 = "";
+    md5name = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032-NotoNaskhArabic-v2.021.zip";
+  }
+  {
+    name = "NotoSansHebrew-v3.001.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansHebrew-v3.001.zip";
+    sha256 = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb";
+    md5 = "";
+    md5name = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb-NotoSansHebrew-v3.001.zip";
+  }
+  {
+    name = "NotoSansArmenian-v2.008.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansArmenian-v2.008.zip";
+    sha256 = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac";
+    md5 = "";
+    md5name = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac-NotoSansArmenian-v2.008.zip";
+  }
+  {
+    name = "NotoSerifArmenian-v2.008.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSerifArmenian-v2.008.zip";
+    sha256 = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f";
+    md5 = "";
+    md5name = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f-NotoSerifArmenian-v2.008.zip";
+  }
+  {
+    name = "NotoSansGeorgian-v2.005.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansGeorgian-v2.005.zip";
+    sha256 = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b";
+    md5 = "";
+    md5name = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b-NotoSansGeorgian-v2.005.zip";
+  }
+  {
+    name = "NotoSerifGeorgian-v2.003.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSerifGeorgian-v2.003.zip";
+    sha256 = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4";
+    md5 = "";
+    md5name = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4-NotoSerifGeorgian-v2.003.zip";
+  }
+  {
+    name = "NotoSansLao-v2.003.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansLao-v2.003.zip";
+    sha256 = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0";
+    md5 = "";
+    md5name = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0-NotoSansLao-v2.003.zip";
+  }
+  {
+    name = "NotoSerifLao-v2.003.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSerifLao-v2.003.zip";
+    sha256 = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2";
+    md5 = "";
+    md5name = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2-NotoSerifLao-v2.003.zip";
+  }
+  {
+    name = "NotoSansLisu-v2.102.zip";
+    url = "https://dev-www.libreoffice.org/src/NotoSansLisu-v2.102.zip";
+    sha256 = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268";
+    md5 = "";
+    md5name = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268-NotoSansLisu-v2.102.zip";
+  }
+  {
+    name = "culmus-0.140.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/culmus-0.140.tar.gz";
+    sha256 = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3";
+    md5 = "";
+    md5name = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3-culmus-0.140.tar.gz";
+  }
+  {
+    name = "libre-hebrew-1.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libre-hebrew-1.0.tar.gz";
+    sha256 = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a";
+    md5 = "";
+    md5name = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a-libre-hebrew-1.0.tar.gz";
+  }
+  {
+    name = "alef-1.001.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/alef-1.001.tar.gz";
+    sha256 = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52";
+    md5 = "";
+    md5name = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52-alef-1.001.tar.gz";
+  }
+  {
+    name = "Amiri-1.001.zip";
+    url = "https://dev-www.libreoffice.org/src/Amiri-1.001.zip";
+    sha256 = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a";
+    md5 = "";
+    md5name = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a-Amiri-1.001.zip";
+  }
+  {
+    name = "ReemKufi-2.0.zip";
+    url = "https://dev-www.libreoffice.org/src/ReemKufi-2.0.zip";
+    sha256 = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0";
+    md5 = "";
+    md5name = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0-ReemKufi-2.0.zip";
+  }
+  {
+    name = "Scheherazade-2.100.zip";
+    url = "https://dev-www.libreoffice.org/src/Scheherazade-2.100.zip";
+    sha256 = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5";
+    md5 = "";
+    md5name = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5-Scheherazade-2.100.zip";
+  }
+  {
+    name = "Agdasima-2.002.zip";
+    url = "https://dev-www.libreoffice.org/src/Agdasima-2.002.zip";
+    sha256 = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3";
+    md5 = "";
+    md5name = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3-Agdasima-2.002.zip";
+  }
+  {
+    name = "Bacasime_Antique-2.000.zip";
+    url = "https://dev-www.libreoffice.org/src/Bacasime_Antique-2.000.zip";
+    sha256 = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a";
+    md5 = "";
+    md5name = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a-Bacasime_Antique-2.000.zip";
+  }
+  {
+    name = "Belanosima-2.000.zip";
+    url = "https://dev-www.libreoffice.org/src/Belanosima-2.000.zip";
+    sha256 = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449";
+    md5 = "";
+    md5name = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449-Belanosima-2.000.zip";
+  }
+  {
+    name = "Caprasimo-1.001.zip";
+    url = "https://dev-www.libreoffice.org/src/Caprasimo-1.001.zip";
+    sha256 = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b";
+    md5 = "";
+    md5name = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b-Caprasimo-1.001.zip";
+  }
+  {
+    name = "Lugrasimo-1.001.zip";
+    url = "https://dev-www.libreoffice.org/src/Lugrasimo-1.001.zip";
+    sha256 = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503";
+    md5 = "";
+    md5name = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503-Lugrasimo-1.001.zip";
+  }
+  {
+    name = "Lumanosimo-1.010.zip";
+    url = "https://dev-www.libreoffice.org/src/Lumanosimo-1.010.zip";
+    sha256 = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f";
+    md5 = "";
+    md5name = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f-Lumanosimo-1.010.zip";
+  }
+  {
+    name = "Lunasima-2.009.zip";
+    url = "https://dev-www.libreoffice.org/src/Lunasima-2.009.zip";
+    sha256 = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393";
+    md5 = "";
+    md5name = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393-Lunasima-2.009.zip";
+  }
+  {
+    name = "libfreehand-0.1.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.3.tar.xz";
+    sha256 = "a431d78767e5aa27ade7c6d1b7a11a9f1848cb4b9260bf0a6a44689553ecccfe";
+    md5 = "";
+    md5name = "a431d78767e5aa27ade7c6d1b7a11a9f1848cb4b9260bf0a6a44689553ecccfe-libfreehand-0.1.3.tar.xz";
+  }
+  {
+    name = "freetype-2.14.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/freetype-2.14.3.tar.xz";
+    sha256 = "36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f";
+    md5 = "";
+    md5name = "36bc4f1cc413335368ee656c42afca65c5a3987e8768cc28cf11ba775e785a5f-freetype-2.14.3.tar.xz";
+  }
+  {
+    name = "frozen-1.2.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/frozen-1.2.0.tar.gz";
+    sha256 = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823";
+    md5 = "";
+    md5name = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823-frozen-1.2.0.tar.gz";
+  }
+  {
+    name = "glm-1.0.3.zip";
+    url = "https://dev-www.libreoffice.org/src/glm-1.0.3.zip";
+    sha256 = "3aa4347b8f13cba882df1c7b61a6ca910c75a875c56ec3d75d7dc9ae8eac34df";
+    md5 = "";
+    md5name = "3aa4347b8f13cba882df1c7b61a6ca910c75a875c56ec3d75d7dc9ae8eac34df-glm-1.0.3.zip";
+  }
+  {
+    name = "gpgme-1.24.3.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/gpgme-1.24.3.tar.bz2";
+    sha256 = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd";
+    md5 = "";
+    md5name = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd-gpgme-1.24.3.tar.bz2";
+  }
+  {
+    name = "graphite2-minimal-1.3.15.tgz";
+    url = "https://dev-www.libreoffice.org/src/graphite2-minimal-1.3.15.tgz";
+    sha256 = "10cfc69a6f859ce875b9708d170b8222eba76cdb89b6dbb4ee1e375bc7242409";
+    md5 = "";
+    md5name = "10cfc69a6f859ce875b9708d170b8222eba76cdb89b6dbb4ee1e375bc7242409-graphite2-minimal-1.3.15.tgz";
+  }
+  {
+    name = "harfbuzz-12.3.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/harfbuzz-12.3.2.tar.xz";
+    sha256 = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8";
+    md5 = "";
+    md5name = "6f6db164359a2da5a84ef826615b448b33e6306067ad829d85d5b0bf936f1bb8-harfbuzz-12.3.2.tar.xz";
+  }
+  {
+    name = "hsqldb_1_8_0.zip";
+    url = "https://dev-www.libreoffice.org/src/17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
+    sha256 = "d30b13f4ba2e3b6a2d4f020c0dee0a9fb9fc6fbcc2d561f36b78da4bf3802370";
+    md5 = "17410483b5b5f267aa18b7e00b65e6e0";
+    md5name = "17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
+  }
+  {
+    name = "hunspell-1.7.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.3.tar.gz";
+    sha256 = "433274dac0619cb00c2e18b43a3dd3a9d50da5b5613fa9b5c21781e35dd76bc1";
+    md5 = "";
+    md5name = "433274dac0619cb00c2e18b43a3dd3a9d50da5b5613fa9b5c21781e35dd76bc1-hunspell-1.7.3.tar.gz";
+  }
+  {
+    name = "hyphen-2.8.9.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/442b985e604f8143a5a0e7bacd6b2e40-hyphen-2.8.9.tar.gz";
+    sha256 = "783743daf477de8c4d16e3c74b4d2827377017718d8e17e2d9440210246f6abe";
+    md5 = "442b985e604f8143a5a0e7bacd6b2e40";
+    md5name = "442b985e604f8143a5a0e7bacd6b2e40-hyphen-2.8.9.tar.gz";
+  }
+  {
+    name = "IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
+    sha256 = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023";
+    md5 = "";
+    md5name = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023-IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
+  }
+  {
+    name = "icu4c-78.3-sources.tgz";
+    url = "https://dev-www.libreoffice.org/src/icu4c-78.3-sources.tgz";
+    sha256 = "3a2e7a47604ba702f345878308e6fefeca612ee895cf4a5f222e7955fabfe0c0";
+    md5 = "";
+    md5name = "3a2e7a47604ba702f345878308e6fefeca612ee895cf4a5f222e7955fabfe0c0-icu4c-78.3-sources.tgz";
+  }
+  {
+    name = "icu4c-78.3-data.zip";
+    url = "https://dev-www.libreoffice.org/src/icu4c-78.3-data.zip";
+    sha256 = "9d8b3899096aeb83e4e21ef8a40fec9e03b28db18c48452efac882ce25a91e27";
+    md5 = "";
+    md5name = "9d8b3899096aeb83e4e21ef8a40fec9e03b28db18c48452efac882ce25a91e27-icu4c-78.3-data.zip";
+  }
+  {
+    name = "Java-WebSocket-1.6.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/Java-WebSocket-1.6.0.tar.gz";
+    sha256 = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728";
+    md5 = "";
+    md5name = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728-Java-WebSocket-1.6.0.tar.gz";
+  }
+  {
+    name = "flow-engine-0.9.4.zip";
+    url = "https://dev-www.libreoffice.org/src/ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
+    sha256 = "233f66e8d25c5dd971716d4200203a612a407649686ef3b52075d04b4c9df0dd";
+    md5 = "ba2930200c9f019c2d93a8c88c651a0f";
+    md5name = "ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
+  }
+  {
+    name = "flute-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
+    sha256 = "1b5b24f7bc543c0362b667692f78db8bab4ed6dafc6172f104d0bd3757d8a133";
+    md5 = "d8bd5eed178db6e2b18eeed243f85aa8";
+    md5name = "d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
+  }
+  {
+    name = "libbase-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
+    sha256 = "75c80359c9ce343c20aab8a36a45cb3b9ee7c61cf92c13ae45399d854423a9ba";
+    md5 = "eeb2c7ddf0d302fba4bfc6e97eac9624";
+    md5name = "eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
+  }
+  {
+    name = "libfonts-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
+    sha256 = "e0531091787c0f16c83965fdcbc49162c059d7f0c64669e7f119699321549743";
+    md5 = "3bdf40c0d199af31923e900d082ca2dd";
+    md5name = "3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
+  }
+  {
+    name = "libformula-1.1.7.zip";
+    url = "https://dev-www.libreoffice.org/src/3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
+    sha256 = "5826d1551bf599b85742545f6e01a0079b93c1b2c8434bf409eddb3a29e4726b";
+    md5 = "3404ab6b1792ae5f16bbd603bd1e1d03";
+    md5name = "3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
+  }
+  {
+    name = "liblayout-0.2.10.zip";
+    url = "https://dev-www.libreoffice.org/src/db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
+    sha256 = "e1fb87f3f7b980d33414473279615c4644027e013012d156efa538bc2b031772";
+    md5 = "db60e4fde8dd6d6807523deb71ee34dc";
+    md5name = "db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
+  }
+  {
+    name = "libloader-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
+    sha256 = "3d853b19b1d94a6efa69e7af90f7f2b09ecf302913bee3da796c15ecfebcfac8";
+    md5 = "97b2d4dba862397f446b217e2b623e71";
+    md5name = "97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
+  }
+  {
+    name = "librepository-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
+    sha256 = "abe2c57ac12ba45d83563b02e240fa95d973376de2f720aab8fe11f2e621c095";
+    md5 = "8ce2fcd72becf06c41f7201d15373ed9";
+    md5name = "8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
+  }
+  {
+    name = "libserializer-1.1.6.zip";
+    url = "https://dev-www.libreoffice.org/src/f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
+    sha256 = "05640a1f6805b2b2d7e2cb9c50db9a5cb084e3c52ab1a71ce015239b4a1d4343";
+    md5 = "f94d9870737518e3b597f9265f4e9803";
+    md5name = "f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
+  }
+  {
+    name = "libxml-1.1.7.zip";
+    url = "https://dev-www.libreoffice.org/src/ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
+    sha256 = "7d2797fe9f79a77009721e3f14fa4a1dec17a6d706bdc93f85f1f01d124fab66";
+    md5 = "ace6ab49184e329db254e454a010f56d";
+    md5name = "ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
+  }
+  {
+    name = "sacjava-1.3.zip";
+    url = "https://dev-www.libreoffice.org/src/39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
+    sha256 = "085f2112c51fa8c1783fac12fbd452650596415121348393bb51f0f7e85a9045";
+    md5 = "39bb3fcea1514f1369fcfc87542390fd";
+    md5name = "39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
+  }
+  {
+    name = "libjpeg-turbo-3.1.4.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libjpeg-turbo-3.1.4.1.tar.gz";
+    sha256 = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022";
+    md5 = "";
+    md5name = "ecae8008e2cc9ade2f2c1bb9d5e6d4fb73e7c433866a056bd82980741571a022-libjpeg-turbo-3.1.4.1.tar.gz";
+  }
+  {
+    name = "language-subtag-registry-2026-06-14.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2026-06-14.tar.bz2";
+    sha256 = "e74af13fd11fbcb24a5910d0f50e45d8505d86267bde2bb2d1d45aed966bc3bb";
+    md5 = "";
+    md5name = "e74af13fd11fbcb24a5910d0f50e45d8505d86267bde2bb2d1d45aed966bc3bb-language-subtag-registry-2026-06-14.tar.bz2";
+  }
+  {
+    name = "lcms2-2.19.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lcms2-2.19.1.tar.gz";
+    sha256 = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8";
+    md5 = "";
+    md5name = "bfc54f7bab59fbc921012014a8032e4cba4abd46db47d46b76416a8c0b2815c8-lcms2-2.19.1.tar.gz";
+  }
+  {
+    name = "libassuan-3.0.2.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/libassuan-3.0.2.tar.bz2";
+    sha256 = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6";
+    md5 = "";
+    md5name = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6-libassuan-3.0.2.tar.bz2";
+  }
+  {
+    name = "libatomic_ops-7.10.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libatomic_ops-7.10.0.tar.gz";
+    sha256 = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0";
+    md5 = "";
+    md5name = "0db3ebff755db170f65e74a64ec4511812e9ee3185c232eeffeacd274190dfb0-libatomic_ops-7.10.0.tar.gz";
+  }
+  {
+    name = "libeot-0.01.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/libeot-0.01.tar.bz2";
+    sha256 = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a";
+    md5 = "";
+    md5name = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a-libeot-0.01.tar.bz2";
+  }
+  {
+    name = "libexttextcat-3.4.8.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libexttextcat-3.4.8.tar.xz";
+    sha256 = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59";
+    md5 = "";
+    md5name = "93eb89fd4fc8f565806354e100e778b3ac9a24e5fc04c24e6a83fb1e9b6c9d59-libexttextcat-3.4.8.tar.xz";
+  }
+  {
+    name = "libffi-3.5.2.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libffi-3.5.2.tar.gz";
+    sha256 = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc";
+    md5 = "";
+    md5name = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc-libffi-3.5.2.tar.gz";
+  }
+  {
+    name = "libgpg-error-1.61.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/libgpg-error-1.61.tar.bz2";
+    sha256 = "7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93";
+    md5 = "";
+    md5name = "7a85413f2bc354f4f8aa832b718af122e48965e9e0eb9012ee659c13c6385c93-libgpg-error-1.61.tar.bz2";
+  }
+  {
+    name = "liblangtag-0.6.8.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/liblangtag-0.6.8.tar.bz2";
+    sha256 = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2";
+    md5 = "";
+    md5name = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2-liblangtag-0.6.8.tar.bz2";
+  }
+  {
+    name = "libnumbertext-1.0.11.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libnumbertext-1.0.11.tar.xz";
+    sha256 = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0";
+    md5 = "";
+    md5name = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0-libnumbertext-1.0.11.tar.xz";
+  }
+  {
+    name = "ltm-1.3.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/ltm-1.3.0.tar.xz";
+    sha256 = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08";
+    md5 = "";
+    md5name = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08-ltm-1.3.0.tar.xz";
+  }
+  {
+    name = "libwebp-1.6.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/libwebp-1.6.0.tar.gz";
+    sha256 = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564";
+    md5 = "";
+    md5name = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564-libwebp-1.6.0.tar.gz";
+  }
+  {
+    name = "xmlsec1-1.3.12.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/xmlsec1-1.3.12.tar.gz";
+    sha256 = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923";
+    md5 = "";
+    md5name = "24045199af12d93fe5fdbbbf7e386e823e4842071e9432e2b90ac108b889a923-xmlsec1-1.3.12.tar.gz";
+  }
+  {
+    name = "libxml2-2.14.6.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libxml2-2.14.6.tar.xz";
+    sha256 = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a";
+    md5 = "";
+    md5name = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a-libxml2-2.14.6.tar.xz";
+  }
+  {
+    name = "libxslt-1.1.45.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libxslt-1.1.45.tar.xz";
+    sha256 = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e";
+    md5 = "";
+    md5name = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e-libxslt-1.1.45.tar.xz";
+  }
+  {
+    name = "lp_solve_5.5.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
+    sha256 = "171816288f14215c69e730f7a4f1c325739873e21f946ff83884b350574e6695";
+    md5 = "26b3e95ddf3d9c077c480ea45874b3b8";
+    md5name = "26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
+  }
+  {
+    name = "lxml-6.1.1.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/lxml-6.1.1.tar.gz";
+    sha256 = "ba96ae44888e0185281e937633a743ea90d5a196c6000f82565ebb0580012d40";
+    md5 = "";
+    md5name = "ba96ae44888e0185281e937633a743ea90d5a196c6000f82565ebb0580012d40-lxml-6.1.1.tar.gz";
+  }
+  {
+    name = "xz-5.8.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/xz-5.8.3.tar.gz";
+    sha256 = "3d3a1b973af218114f4f889bbaa2f4c037deaae0c8e815eec381c3d546b974a0";
+    md5 = "";
+    md5name = "3d3a1b973af218114f4f889bbaa2f4c037deaae0c8e815eec381c3d546b974a0-xz-5.8.3.tar.gz";
+  }
+  {
+    name = "mariadb-connector-c-3.3.19-src.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.19-src.tar.gz";
+    sha256 = "30dcc69a3a2f40092a8352008fdd757d7403b086d6393e2af0d1aea95b2356ba";
+    md5 = "";
+    md5name = "30dcc69a3a2f40092a8352008fdd757d7403b086d6393e2af0d1aea95b2356ba-mariadb-connector-c-3.3.19-src.tar.gz";
+  }
+  {
+    name = "mdds-3.1.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/mdds-3.1.0.tar.xz";
+    sha256 = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c";
+    md5 = "";
+    md5name = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c-mdds-3.1.0.tar.xz";
+  }
+  {
+    name = "mDNSResponder-878.200.35.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/mDNSResponder-878.200.35.tar.gz";
+    sha256 = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0";
+    md5 = "";
+    md5name = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0-mDNSResponder-878.200.35.tar.gz";
+  }
+  {
+    name = "meson-1.8.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/meson-1.8.3.tar.gz";
+    sha256 = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf";
+    md5 = "";
+    md5name = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf-meson-1.8.3.tar.gz";
+  }
+  {
+    name = "libmspub-0.1.5.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libmspub-0.1.5.tar.xz";
+    sha256 = "3671095f5a10bee8a755052a30576952c5b16d8b0f2ba9f2fb998338c18cb119";
+    md5 = "";
+    md5name = "3671095f5a10bee8a755052a30576952c5b16d8b0f2ba9f2fb998338c18cb119-libmspub-0.1.5.tar.xz";
+  }
+  {
+    name = "libmwaw-0.3.23.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libmwaw-0.3.23.tar.xz";
+    sha256 = "ac3590f691a2904eb8c7dc8b757b8a29f125f592449e421459ae8fa928b399eb";
+    md5 = "";
+    md5name = "ac3590f691a2904eb8c7dc8b757b8a29f125f592449e421459ae8fa928b399eb-libmwaw-0.3.23.tar.xz";
+  }
+  {
+    name = "mythes-1.2.6.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/mythes-1.2.6.tar.xz";
+    sha256 = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5";
+    md5 = "";
+    md5name = "97bd2ba5738aebdba1bc31f30f1be42f1404386c94105ad5990d839a1311c8a5-mythes-1.2.6.tar.xz";
+  }
+  {
+    name = "nss-3.124-with-nspr-4.39.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/nss-3.124-with-nspr-4.39.tar.gz";
+    sha256 = "362de77e31a16e64be500a22980448c7f08e98dd8ab85c29d0c5e41d4df68d1c";
+    md5 = "";
+    md5name = "362de77e31a16e64be500a22980448c7f08e98dd8ab85c29d0c5e41d4df68d1c-nss-3.124-with-nspr-4.39.tar.gz";
+  }
+  {
+    name = "libodfgen-0.1.8.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libodfgen-0.1.8.tar.xz";
+    sha256 = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625";
+    md5 = "";
+    md5name = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625-libodfgen-0.1.8.tar.xz";
+  }
+  {
+    name = "odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
+    url = "https://dev-www.libreoffice.org/src/../extern/odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
+    sha256 = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0";
+    md5 = "";
+    md5name = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0-odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
+  }
+  {
+    name = "officeotron-0.8.5.jar";
+    url = "https://dev-www.libreoffice.org/src/../extern/officeotron-0.8.5.jar";
+    sha256 = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708";
+    md5 = "";
+    md5name = "0c2a4227394ac78147387f1c1ff1063e87f2151ffc91f1eb97bb17c2650fa708-officeotron-0.8.5.jar";
+  }
+  {
+    name = "onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
+    sha256 = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90";
+    md5 = "";
+    md5name = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90-onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
+  }
+  {
+    name = "openldap-2.6.13.tgz";
+    url = "https://dev-www.libreoffice.org/src/openldap-2.6.13.tgz";
+    sha256 = "d693b49517a42efb85a1a364a310aed16a53d428d1b46c0d31ef3fba78fcb656";
+    md5 = "";
+    md5name = "d693b49517a42efb85a1a364a310aed16a53d428d1b46c0d31ef3fba78fcb656-openldap-2.6.13.tgz";
+  }
+  {
+    name = "openssl-3.5.7.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/openssl-3.5.7.tar.gz";
+    sha256 = "a8c0d28a529ca480f9f36cf5792e2cd21984552a3c8e4aa11a24aa31aeac98e8";
+    md5 = "";
+    md5name = "a8c0d28a529ca480f9f36cf5792e2cd21984552a3c8e4aa11a24aa31aeac98e8-openssl-3.5.7.tar.gz";
+  }
+  {
+    name = "liborcus-0.21.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/liborcus-0.21.0.tar.xz";
+    sha256 = "1c6e473d6b8a63d61d0e6874a1762d6f0e0e78338d763e48ac93126ecde19b37";
+    md5 = "";
+    md5name = "1c6e473d6b8a63d61d0e6874a1762d6f0e0e78338d763e48ac93126ecde19b37-liborcus-0.21.0.tar.xz";
+  }
+  {
+    name = "libpagemaker-0.0.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libpagemaker-0.0.4.tar.xz";
+    sha256 = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d";
+    md5 = "";
+    md5name = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d-libpagemaker-0.0.4.tar.xz";
+  }
+  {
+    name = "pdfium-7471.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/pdfium-7471.tar.bz2";
+    sha256 = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5";
+    md5 = "";
+    md5name = "7144b0fa78fd408997e7b84ffd3c257db602e392a1bb1584828d80e60b6b27c5-pdfium-7471.tar.bz2";
+  }
+  {
+    name = "afdko-4.0.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/afdko-4.0.3.tar.gz";
+    sha256 = "5feed7c2468e25b25fce0479c04af07f4ed2680bc9251bb4c4aef9ec2fba5720";
+    md5 = "";
+    md5name = "5feed7c2468e25b25fce0479c04af07f4ed2680bc9251bb4c4aef9ec2fba5720-afdko-4.0.3.tar.gz";
+  }
+  {
+    name = "antlr4-cpp-runtime-4.13.2-source.zip";
+    url = "https://dev-www.libreoffice.org/src/antlr4-cpp-runtime-4.13.2-source.zip";
+    sha256 = "0ed13668906e86dbc0dcddf30fdee68c10203dea4e83852b4edb810821bee3c4";
+    md5 = "";
+    md5name = "0ed13668906e86dbc0dcddf30fdee68c10203dea4e83852b4edb810821bee3c4-antlr4-cpp-runtime-4.13.2-source.zip";
+  }
+  {
+    name = "pixman-0.46.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/pixman-0.46.4.tar.xz";
+    sha256 = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239";
+    md5 = "";
+    md5name = "a098c33924754ad43f981b740f6d576c70f9ed1006e12221b1845431ebce1239-pixman-0.46.4.tar.xz";
+  }
+  {
+    name = "libpng-1.6.58.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libpng-1.6.58.tar.xz";
+    sha256 = "28eb403f51f0f7405249132cecfe82ea5c0ef97f1b32c5a65828814ae0d34775";
+    md5 = "";
+    md5name = "28eb403f51f0f7405249132cecfe82ea5c0ef97f1b32c5a65828814ae0d34775-libpng-1.6.58.tar.xz";
+  }
+  {
+    name = "tiff-4.7.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/tiff-4.7.2.tar.xz";
+    sha256 = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88";
+    md5 = "";
+    md5name = "4996f0c4f93094719b1ca5c6279b20e588773ba8a247533e486416fb662ddb88-tiff-4.7.2.tar.xz";
+  }
+  {
+    name = "poppler-26.06.0.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/poppler-26.06.0.tar.xz";
+    sha256 = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4";
+    md5 = "";
+    md5name = "4cb4e5a3dc8cb5eec751c8a23c8ba19f61f96dedc0cd07d2aee6b0c8e2cf6ba4-poppler-26.06.0.tar.xz";
+  }
+  {
+    name = "poppler-data-0.4.12.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/poppler-data-0.4.12.tar.gz";
+    sha256 = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74";
+    md5 = "";
+    md5name = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74-poppler-data-0.4.12.tar.gz";
+  }
+  {
+    name = "postgresql-15.18.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/postgresql-15.18.tar.bz2";
+    sha256 = "11df0df97fe3ea4ba9a791faaf39cee1d2fe571e78885b5b55d8517d27c323b4";
+    md5 = "";
+    md5name = "11df0df97fe3ea4ba9a791faaf39cee1d2fe571e78885b5b55d8517d27c323b4-postgresql-15.18.tar.bz2";
+  }
+  {
+    name = "Python-3.12.13.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/Python-3.12.13.tar.xz";
+    sha256 = "c08bc65a81971c1dd5783182826503369466c7e67374d1646519adf05207b684";
+    md5 = "";
+    md5name = "c08bc65a81971c1dd5783182826503369466c7e67374d1646519adf05207b684-Python-3.12.13.tar.xz";
+  }
+  {
+    name = "python.3.12.8.nupkg";
+    url = "https://dev-www.libreoffice.org/src/python.3.12.8.nupkg";
+    sha256 = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d";
+    md5 = "";
+    md5name = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d-python.3.12.8.nupkg";
+  }
+  {
+    name = "libqxp-0.0.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libqxp-0.0.3.tar.xz";
+    sha256 = "4687a9cc96c32d7406e5072c4da150fca696c563e5cde62b024f82fa53d32332";
+    md5 = "";
+    md5name = "4687a9cc96c32d7406e5072c4da150fca696c563e5cde62b024f82fa53d32332-libqxp-0.0.3.tar.xz";
+  }
+  {
+    name = "raptor2-2.0.16.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/raptor2-2.0.16.tar.gz";
+    sha256 = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680";
+    md5 = "";
+    md5name = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680-raptor2-2.0.16.tar.gz";
+  }
+  {
+    name = "rasqal-0.9.33.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
+    sha256 = "6924c9ac6570bd241a9669f83b467c728a322470bf34f4b2da4f69492ccfd97c";
+    md5 = "1f5def51ca0026cd192958ef07228b52";
+    md5name = "1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
+  }
+  {
+    name = "redland-1.0.17.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
+    sha256 = "de1847f7b59021c16bdc72abb4d8e2d9187cd6124d69156f3326dd34ee043681";
+    md5 = "e5be03eda13ef68aabab6e42aa67715e";
+    md5name = "e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
+  }
+  {
+    name = "librevenge-0.0.6.tar.bz2";
+    url = "https://dev-www.libreoffice.org/src/librevenge-0.0.6.tar.bz2";
+    sha256 = "52a65e904d255dbdd97a8b7bb28d6574e14f999eb01416aff004502406d0904d";
+    md5 = "";
+    md5name = "52a65e904d255dbdd97a8b7bb28d6574e14f999eb01416aff004502406d0904d-librevenge-0.0.6.tar.bz2";
+  }
+  {
+    name = "md4c-release-0.5.3.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/md4c-release-0.5.3.tar.gz";
+    sha256 = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e";
+    md5 = "";
+    md5name = "353c346f376b87c954a13f3415ede2d51264cc61dc5abcd38ff1d2aa0d059b9e-md4c-release-0.5.3.tar.gz";
+  }
+  {
+    name = "rhino-1.7.15.1.zip";
+    url = "https://dev-www.libreoffice.org/src/rhino-1.7.15.1.zip";
+    sha256 = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad";
+    md5 = "";
+    md5name = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad-rhino-1.7.15.1.zip";
+  }
+  {
+    name = "skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
+    sha256 = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc";
+    md5 = "";
+    md5name = "45ae58e84fa2d1e261bfc980e1c5b7bbfaf83887e3813795bd343d3786f4d0bc-skia-m142-f4ed99d2443962782cf5f8b4dd27179f131e7cbe.tar.xz";
+  }
+  {
+    name = "sqlite-amalgamation-3530300.zip";
+    url = "https://dev-www.libreoffice.org/src/sqlite-amalgamation-3530300.zip";
+    sha256 = "646421e12aac110282ef8cc68f1a62d4bb15fc7b8f09da0b53e29ee690500431";
+    md5 = "";
+    md5name = "646421e12aac110282ef8cc68f1a62d4bb15fc7b8f09da0b53e29ee690500431-sqlite-amalgamation-3530300.zip";
+  }
+  {
+    name = "libstaroffice-0.0.8.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libstaroffice-0.0.8.tar.xz";
+    sha256 = "bbca92882e96c55bd1527670866d6bc7529ccb12786da55a2398b60a063378da";
+    md5 = "";
+    md5name = "bbca92882e96c55bd1527670866d6bc7529ccb12786da55a2398b60a063378da-libstaroffice-0.0.8.tar.xz";
+  }
+  {
+    name = "twaindsm_2.4.1.orig.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/twaindsm_2.4.1.orig.tar.gz";
+    sha256 = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6";
+    md5 = "";
+    md5name = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6-twaindsm_2.4.1.orig.tar.gz";
+  }
+  {
+    name = "libvisio-0.1.11.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libvisio-0.1.11.tar.xz";
+    sha256 = "2a6efd40b6d9dbcb70fba3be53112366882ba97b57151df3698dfa478c8d8dd3";
+    md5 = "";
+    md5name = "2a6efd40b6d9dbcb70fba3be53112366882ba97b57151df3698dfa478c8d8dd3-libvisio-0.1.11.tar.xz";
+  }
+  {
+    name = "libwpd-0.10.3.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libwpd-0.10.3.tar.xz";
+    sha256 = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09";
+    md5 = "";
+    md5name = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09-libwpd-0.10.3.tar.xz";
+  }
+  {
+    name = "libwpg-0.3.4.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libwpg-0.3.4.tar.xz";
+    sha256 = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3";
+    md5 = "";
+    md5name = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3-libwpg-0.3.4.tar.xz";
+  }
+  {
+    name = "libwps-0.4.14.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libwps-0.4.14.tar.xz";
+    sha256 = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de";
+    md5 = "";
+    md5name = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de-libwps-0.4.14.tar.xz";
+  }
+  {
+    name = "xsltml_2.1.2.zip";
+    url = "https://dev-www.libreoffice.org/src/a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
+    sha256 = "75823776fb51a9c526af904f1503a7afaaab900fba83eda64f8a41073724c870";
+    md5 = "a7983f859eafb2677d7ff386a023bc40";
+    md5name = "a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
+  }
+  {
+    name = "y-crdt-0.23.5.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/y-crdt-0.23.5.tar.gz";
+    sha256 = "67c02f1b74fda33bcc824a310028c100ce2a84b6e63ade46ae1a3258e867a225";
+    md5 = "";
+    md5name = "67c02f1b74fda33bcc824a310028c100ce2a84b6e63ade46ae1a3258e867a225-y-crdt-0.23.5.tar.gz";
+  }
+  {
+    name = "zlib-1.3.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/zlib-1.3.2.tar.xz";
+    sha256 = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3";
+    md5 = "";
+    md5name = "d7a0654783a4da529d1bb793b7ad9c3318020af77667bcae35f95d0e42a792f3-zlib-1.3.2.tar.xz";
+  }
+  {
+    name = "zstd-1.5.7.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/zstd-1.5.7.tar.gz";
+    sha256 = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3";
+    md5 = "";
+    md5name = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3-zstd-1.5.7.tar.gz";
+  }
+  {
+    name = "libzmf-0.0.2.tar.xz";
+    url = "https://dev-www.libreoffice.org/src/libzmf-0.0.2.tar.xz";
+    sha256 = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22";
+    md5 = "";
+    md5name = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22-libzmf-0.0.2.tar.xz";
+  }
+  {
+    name = "zxcvbn-c-2.6.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/zxcvbn-c-2.6.tar.gz";
+    sha256 = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a";
+    md5 = "";
+    md5name = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a-zxcvbn-c-2.6.tar.gz";
+  }
+  {
+    name = "zxing-cpp-2.3.0.tar.gz";
+    url = "https://dev-www.libreoffice.org/src/zxing-cpp-2.3.0.tar.gz";
+    sha256 = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba";
+    md5 = "";
+    md5name = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba-zxing-cpp-2.3.0.tar.gz";
+  }
+]
diff --git a/pkgs/applications/office/libreoffice/src-stable/help.nix b/pkgs/applications/office/libreoffice/src-stable/help.nix
new file mode 100644
index 000000000000..daac30ba3fe2
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/src-stable/help.nix
@@ -0,0 +1,5 @@
+{ fetchurl, ... }:
+fetchurl {
+  sha256 = "00qphj40xxxkclf8ba5abc5jbhm9qh5ig6ns448y221lnlpf1yvk";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-help-26.2.5.2.tar.xz";
+}
diff --git a/pkgs/applications/office/libreoffice/src-stable/main.nix b/pkgs/applications/office/libreoffice/src-stable/main.nix
new file mode 100644
index 000000000000..ee90e404b808
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/src-stable/main.nix
@@ -0,0 +1,5 @@
+{ fetchurl, ... }:
+fetchurl {
+  sha256 = "1slzcq7m9kgqpqk7l7rfy2l5qsanfpzwi8gbv2wxk8fi3zp8biwf";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-26.2.5.2.tar.xz";
+}
diff --git a/pkgs/applications/office/libreoffice/src-stable/translations.nix b/pkgs/applications/office/libreoffice/src-stable/translations.nix
new file mode 100644
index 000000000000..594fcfb886df
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/src-stable/translations.nix
@@ -0,0 +1,5 @@
+{ fetchurl, ... }:
+fetchurl {
+  sha256 = "1dvz0sykfj624mzyspg99k7bx9ynz25cpjlp68lj3aqdzvgdpwa4";
+  url = "https://download.documentfoundation.org/libreoffice/src/26.2.5/libreoffice-translations-26.2.5.2.tar.xz";
+}
diff --git a/pkgs/applications/office/libreoffice/src-stable/version.nix b/pkgs/applications/office/libreoffice/src-stable/version.nix
new file mode 100644
index 000000000000..0e5bfe2dc3cf
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/src-stable/version.nix
@@ -0,0 +1 @@
+"26.2.5.2"
diff --git a/pkgs/applications/office/libreoffice/src-still/deps.nix b/pkgs/applications/office/libreoffice/src-still/deps.nix
deleted file mode 100644
index b2f5dd10ac5e..000000000000
--- a/pkgs/applications/office/libreoffice/src-still/deps.nix
+++ /dev/null
@@ -1,1017 +0,0 @@
-[
-  {
-    name = "libabw-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libabw-0.1.3.tar.xz";
-    sha256 = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed";
-    md5 = "";
-    md5name = "e763a9dc21c3d2667402d66e202e3f8ef4db51b34b79ef41f56cacb86dcd6eed-libabw-0.1.3.tar.xz";
-  }
-  {
-    name = "phc-winner-argon2-20190702.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/phc-winner-argon2-20190702.tar.gz";
-    sha256 = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c";
-    md5 = "";
-    md5name = "daf972a89577f8772602bf2eb38b6a3dd3d922bf5724d45e7f9589b5e830442c-phc-winner-argon2-20190702.tar.gz";
-  }
-  {
-    name = "boost_1_88_0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/boost_1_88_0.tar.xz";
-    sha256 = "5c67a448c562f1606e38203ba7ed7e8d7453581b6b9ca324e96205eae0da5ff8";
-    md5 = "";
-    md5name = "5c67a448c562f1606e38203ba7ed7e8d7453581b6b9ca324e96205eae0da5ff8-boost_1_88_0.tar.xz";
-  }
-  {
-    name = "box2d-2.4.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/box2d-2.4.1.tar.gz";
-    sha256 = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2";
-    md5 = "";
-    md5name = "d6b4650ff897ee1ead27cf77a5933ea197cbeef6705638dd181adc2e816b23c2-box2d-2.4.1.tar.gz";
-  }
-  {
-    name = "breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-    sha256 = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91";
-    md5 = "";
-    md5name = "c44a2e898895cfc13b42d2371ba4b88b0777d7782214d6cdc91c33720f3b0d91-breakpad-b324760c7f53667af128a6b77b790323da04fcb9.tar.xz";
-  }
-  {
-    name = "bsh-2.1.1-src.zip";
-    url = "https://dev-www.libreoffice.org/src/bsh-2.1.1-src.zip";
-    sha256 = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c";
-    md5 = "";
-    md5name = "2248387ceaa319840434a3547a8b2fec12f95a8418ee039ce5ff5726053a139c-bsh-2.1.1-src.zip";
-  }
-  {
-    name = "bzip2-1.0.8.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/bzip2-1.0.8.tar.gz";
-    sha256 = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269";
-    md5 = "";
-    md5name = "ab5a03176ee106d3f0fa90e381da478ddae405918153cca248e682cd0c4a2269-bzip2-1.0.8.tar.gz";
-  }
-  {
-    name = "cairo-1.17.6.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/cairo-1.17.6.tar.xz";
-    sha256 = "4eebc4c2bad0402bc3f501db184417094657d111fb6c06f076a82ea191fe1faf";
-    md5 = "";
-    md5name = "4eebc4c2bad0402bc3f501db184417094657d111fb6c06f076a82ea191fe1faf-cairo-1.17.6.tar.xz";
-  }
-  {
-    name = "libcdr-0.1.8.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcdr-0.1.8.tar.xz";
-    sha256 = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c";
-    md5 = "";
-    md5name = "ced677c8300b29c91d3004bb1dddf0b99761bf5544991c26c2ee8f427e87193c-libcdr-0.1.8.tar.xz";
-  }
-  {
-    name = "clucene-core-2.3.3.4.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
-    sha256 = "ddfdc433dd8ad31b5c5819cc4404a8d2127472a3b720d3e744e8c51d79732eab";
-    md5 = "48d647fbd8ef8889e5a7f422c1bfda94";
-    md5name = "48d647fbd8ef8889e5a7f422c1bfda94-clucene-core-2.3.3.4.tar.gz";
-  }
-  {
-    name = "dragonbox-1.1.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/dragonbox-1.1.3.tar.gz";
-    sha256 = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384";
-    md5 = "";
-    md5name = "09d63b05e9c594ec423778ab59b7a5aa1d76fdd71d25c7048b0258c4ec9c3384-dragonbox-1.1.3.tar.gz";
-  }
-  {
-    name = "dtoa-20180411.tgz";
-    url = "https://dev-www.libreoffice.org/src/dtoa-20180411.tgz";
-    sha256 = "0082d0684f7db6f62361b76c4b7faba19e0c7ce5cb8e36c4b65fea8281e711b4";
-    md5 = "";
-    md5name = "0082d0684f7db6f62361b76c4b7faba19e0c7ce5cb8e36c4b65fea8281e711b4-dtoa-20180411.tgz";
-  }
-  {
-    name = "libcmis-0.6.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libcmis-0.6.2.tar.xz";
-    sha256 = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644";
-    md5 = "";
-    md5name = "1b5c2d7258ff93eb5f9958ff0e4dfd7332dc75a071bb717dde2217a26602a644-libcmis-0.6.2.tar.xz";
-  }
-  {
-    name = "CoinMP-1.8.4.tgz";
-    url = "https://dev-www.libreoffice.org/src/CoinMP-1.8.4.tgz";
-    sha256 = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d";
-    md5 = "";
-    md5name = "3459fb0ccbdd39342744684338984ac4cc153fb0434f4cae8cf74bd67490a38d-CoinMP-1.8.4.tgz";
-  }
-  {
-    name = "cppunit-1.15.1.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/cppunit-1.15.1.tar.gz";
-    sha256 = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7";
-    md5 = "";
-    md5name = "89c5c6665337f56fd2db36bc3805a5619709d51fb136e51937072f63fcc717a7-cppunit-1.15.1.tar.gz";
-  }
-  {
-    name = "curl-8.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/curl-8.14.1.tar.xz";
-    sha256 = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd";
-    md5 = "";
-    md5name = "f4619a1e2474c4bbfedc88a7c2191209c8334b48fa1f4e53fd584cc12e9120dd-curl-8.14.1.tar.xz";
-  }
-  {
-    name = "libe-book-0.1.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libe-book-0.1.3.tar.xz";
-    sha256 = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9";
-    md5 = "";
-    md5name = "7e8d8ff34f27831aca3bc6f9cc532c2f90d2057c778963b884ff3d1e34dfe1f9-libe-book-0.1.3.tar.xz";
-  }
-  {
-    name = "libepoxy-1.5.10.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libepoxy-1.5.10.tar.gz";
-    sha256 = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15";
-    md5 = "";
-    md5name = "a7ced37f4102b745ac86d6a70a9da399cc139ff168ba6b8002b4d8d43c900c15-libepoxy-1.5.10.tar.gz";
-  }
-  {
-    name = "epm-3.7.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
-    sha256 = "b3fc4c5445de6c9a801504a3ea3efb2d4ea9d5a622c9427e716736e7713ddb91";
-    md5 = "3ade8cfe7e59ca8e65052644fed9fca4";
-    md5name = "3ade8cfe7e59ca8e65052644fed9fca4-epm-3.7.tar.gz";
-  }
-  {
-    name = "libepubgen-0.1.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libepubgen-0.1.1.tar.xz";
-    sha256 = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad";
-    md5 = "";
-    md5name = "03e084b994cbeffc8c3dd13303b2cb805f44d8f2c3b79f7690d7e3fc7f6215ad-libepubgen-0.1.1.tar.xz";
-  }
-  {
-    name = "libetonyek-0.1.13.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libetonyek-0.1.13.tar.xz";
-    sha256 = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709";
-    md5 = "";
-    md5name = "032b71cb597edd92a0b270b916188281bc35be55296b263f6817b29adbcb1709-libetonyek-0.1.13.tar.xz";
-  }
-  {
-    name = "expat-2.7.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/expat-2.7.4.tar.xz";
-    sha256 = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0";
-    md5 = "";
-    md5name = "9e9cabb457c1e09de91db2706d8365645792638eb3be1f94dbb2149301086ac0-expat-2.7.4.tar.xz";
-  }
-  {
-    name = "Firebird-3.0.7.33374-0.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/Firebird-3.0.7.33374-0.tar.bz2";
-    sha256 = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76";
-    md5 = "";
-    md5name = "acb85cedafa10ce106b1823fb236b1b3e5d942a5741e8f8435cc8ccfec0afe76-Firebird-3.0.7.33374-0.tar.bz2";
-  }
-  {
-    name = "fontconfig-2.17.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/fontconfig-2.17.1.tar.xz";
-    sha256 = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541";
-    md5 = "";
-    md5name = "9f5cae93f4fffc1fbc05ae99cdfc708cd60dfd6612ffc0512827025c026fa541-fontconfig-2.17.1.tar.xz";
-  }
-  {
-    name = "crosextrafonts-20130214.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
-    sha256 = "c48d1c2fd613c9c06c959c34da7b8388059e2408d2bb19845dc3ed35f76e4d09";
-    md5 = "368f114c078f94214a308a74c7e991bc";
-    md5name = "368f114c078f94214a308a74c7e991bc-crosextrafonts-20130214.tar.gz";
-  }
-  {
-    name = "crosextrafonts-carlito-20130920.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
-    sha256 = "4bd12b6cbc321c1cf16da76e2c585c925ce956a08067ae6f6c64eff6ccfdaf5a";
-    md5 = "c74b7223abe75949b4af367942d96c7a";
-    md5name = "c74b7223abe75949b4af367942d96c7a-crosextrafonts-carlito-20130920.tar.gz";
-  }
-  {
-    name = "dejavu-fonts-ttf-2.37.zip";
-    url = "https://dev-www.libreoffice.org/src/33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
-    sha256 = "7576310b219e04159d35ff61dd4a4ec4cdba4f35c00e002a136f00e96a908b0a";
-    md5 = "33e1e61fab06a547851ed308b4ffef42";
-    md5name = "33e1e61fab06a547851ed308b4ffef42-dejavu-fonts-ttf-2.37.zip";
-  }
-  {
-    name = "GentiumBasic_1102.zip";
-    url = "https://dev-www.libreoffice.org/src/1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-    sha256 = "2f1a2c5491d7305dffd3520c6375d2f3e14931ee35c6d8ae1e8f098bf1a7b3cc";
-    md5 = "1725634df4bb3dcb1b2c91a6175f8789";
-    md5name = "1725634df4bb3dcb1b2c91a6175f8789-GentiumBasic_1102.zip";
-  }
-  {
-    name = "liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-    sha256 = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3";
-    md5 = "";
-    md5name = "8879d89b5ff7b506c9fc28efc31a5c0b954bbe9333e66e5283d27d20a8519ea3-liberation-narrow-fonts-ttf-1.07.6.tar.gz";
-  }
-  {
-    name = "liberation-fonts-ttf-2.1.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/liberation-fonts-ttf-2.1.5.tar.gz";
-    sha256 = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0";
-    md5 = "";
-    md5name = "7191c669bf38899f73a2094ed00f7b800553364f90e2637010a69c0e268f25d0-liberation-fonts-ttf-2.1.5.tar.gz";
-  }
-  {
-    name = "LinLibertineG-20120116.zip";
-    url = "https://dev-www.libreoffice.org/src/e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-    sha256 = "54adcb2bc8cac0927a647fbd9362f45eff48130ce6e2379dc3867643019e08c5";
-    md5 = "e7a384790b13c29113e22e596ade9687";
-    md5name = "e7a384790b13c29113e22e596ade9687-LinLibertineG-20120116.zip";
-  }
-  {
-    name = "NotoKufiArabic-v2.110.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoKufiArabic-v2.110.zip";
-    sha256 = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df";
-    md5 = "";
-    md5name = "34390882c196f032811f2a3db8982c1e839f69aae3e4c2c1fdd63203150690df-NotoKufiArabic-v2.110.zip";
-  }
-  {
-    name = "NotoSans-v2.015.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSans-v2.015.zip";
-    sha256 = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5";
-    md5 = "";
-    md5name = "0c34df072a3fa7efbb7cbf34950e1f971a4447cffe365d3a359e2d4089b958f5-NotoSans-v2.015.zip";
-  }
-  {
-    name = "NotoSerif-v2.015.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerif-v2.015.zip";
-    sha256 = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1";
-    md5 = "";
-    md5name = "0e9a43c8a4b94ac76f55069ed1d7385bbcaf6b99527a94deb5619e032b7e76c1-NotoSerif-v2.015.zip";
-  }
-  {
-    name = "NotoSerifHebrew-v2.004.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifHebrew-v2.004.zip";
-    sha256 = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da";
-    md5 = "";
-    md5name = "99523f4f21051495f18cbd5169ed0d1e9b395eefe770fece1844a4a7a00c46da-NotoSerifHebrew-v2.004.zip";
-  }
-  {
-    name = "NotoSansArabic-v2.010.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansArabic-v2.010.zip";
-    sha256 = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2";
-    md5 = "";
-    md5name = "a5a34ac1ea01d0d71c083f99440ebfb1f64224474a0d88bb7ef0e2f8d9a996d2-NotoSansArabic-v2.010.zip";
-  }
-  {
-    name = "NotoNaskhArabic-v2.021.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoNaskhArabic-v2.021.zip";
-    sha256 = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032";
-    md5 = "";
-    md5name = "6c050ab9bd087d69b733c505a7576e60c528c2f33cd7b91005a5bd7da4514032-NotoNaskhArabic-v2.021.zip";
-  }
-  {
-    name = "NotoSansHebrew-v3.001.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansHebrew-v3.001.zip";
-    sha256 = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb";
-    md5 = "";
-    md5name = "df0a71814b4e63644cf40fcc4529111b61266b7a2dafbe95068b29a7520cc3cb-NotoSansHebrew-v3.001.zip";
-  }
-  {
-    name = "NotoSansArmenian-v2.008.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansArmenian-v2.008.zip";
-    sha256 = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac";
-    md5 = "";
-    md5name = "eab89b99e134177ca6a3f9f0412a7cb812aafceb13175d686b4c45cb237f64ac-NotoSansArmenian-v2.008.zip";
-  }
-  {
-    name = "NotoSerifArmenian-v2.008.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifArmenian-v2.008.zip";
-    sha256 = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f";
-    md5 = "";
-    md5name = "b21c198a4c76ae598a304decefb3b5c2a4c2d4c3ae226728eff359185f291c6f-NotoSerifArmenian-v2.008.zip";
-  }
-  {
-    name = "NotoSansGeorgian-v2.005.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansGeorgian-v2.005.zip";
-    sha256 = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b";
-    md5 = "";
-    md5name = "10e85011008108308e6feab0408242acb07804da61ede3d3ff236461ae07ab1b-NotoSansGeorgian-v2.005.zip";
-  }
-  {
-    name = "NotoSerifGeorgian-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifGeorgian-v2.003.zip";
-    sha256 = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4";
-    md5 = "";
-    md5name = "cfb41a264b97d463bab6807a5be937ba4a6ddcfa93d519a21b98b0ba73ca27d4-NotoSerifGeorgian-v2.003.zip";
-  }
-  {
-    name = "NotoSansLao-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansLao-v2.003.zip";
-    sha256 = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0";
-    md5 = "";
-    md5name = "5a87c31b1a40ef8147c1e84437e5f0ceba2d4dbbfc0b56a65821ad29870da8c0-NotoSansLao-v2.003.zip";
-  }
-  {
-    name = "NotoSerifLao-v2.003.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSerifLao-v2.003.zip";
-    sha256 = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2";
-    md5 = "";
-    md5name = "e96a303d3347790b0ef3db274971a989a736ce766ec9ea1bea0e1458568a80b2-NotoSerifLao-v2.003.zip";
-  }
-  {
-    name = "NotoSansLisu-v2.102.zip";
-    url = "https://dev-www.libreoffice.org/src/NotoSansLisu-v2.102.zip";
-    sha256 = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268";
-    md5 = "";
-    md5name = "b12a1ff762680681b7ce4d98dd29a7f54d90f5bcadd10c955afc640a27b3a268-NotoSansLisu-v2.102.zip";
-  }
-  {
-    name = "culmus-0.140.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/culmus-0.140.tar.gz";
-    sha256 = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3";
-    md5 = "";
-    md5name = "6daed104481007752a76905000e71c0093c591c8ef3017d1b18222c277fc52e3-culmus-0.140.tar.gz";
-  }
-  {
-    name = "libre-hebrew-1.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libre-hebrew-1.0.tar.gz";
-    sha256 = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a";
-    md5 = "";
-    md5name = "f596257c1db706ce35795b18d7f66a4db99d427725f20e9384914b534142579a-libre-hebrew-1.0.tar.gz";
-  }
-  {
-    name = "alef-1.001.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/alef-1.001.tar.gz";
-    sha256 = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52";
-    md5 = "";
-    md5name = "b98b67602a2c8880a1770f0b9e37c190f29a7e2ade5616784f0b89fbdb75bf52-alef-1.001.tar.gz";
-  }
-  {
-    name = "Amiri-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Amiri-1.001.zip";
-    sha256 = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a";
-    md5 = "";
-    md5name = "cae999a9fc5638cb69cf0812e8bca1437ef1ebbf094f8b3c5b3f0a3ea2ef8c3a-Amiri-1.001.zip";
-  }
-  {
-    name = "ReemKufi-2.0.zip";
-    url = "https://dev-www.libreoffice.org/src/ReemKufi-2.0.zip";
-    sha256 = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0";
-    md5 = "";
-    md5name = "94ae468fd88f37011607f03466bfc3a03fb617682b7bac6419b70de94cac22f0-ReemKufi-2.0.zip";
-  }
-  {
-    name = "Scheherazade-2.100.zip";
-    url = "https://dev-www.libreoffice.org/src/Scheherazade-2.100.zip";
-    sha256 = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5";
-    md5 = "";
-    md5name = "251c8817ceb87d9b661ce1d5b49e732a0116add10abc046be4b8ba5196e149b5-Scheherazade-2.100.zip";
-  }
-  {
-    name = "Agdasima-2.002.zip";
-    url = "https://dev-www.libreoffice.org/src/Agdasima-2.002.zip";
-    sha256 = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3";
-    md5 = "";
-    md5name = "b4c17499f8bc183320ffdcf1f8491c778dd68a237adc056dc08e1fcb2da488f3-Agdasima-2.002.zip";
-  }
-  {
-    name = "Bacasime_Antique-2.000.zip";
-    url = "https://dev-www.libreoffice.org/src/Bacasime_Antique-2.000.zip";
-    sha256 = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a";
-    md5 = "";
-    md5name = "81127cebc97d4ee0b950c2bc2d6be0ed29abfe0d5988435eb9a39e382557250a-Bacasime_Antique-2.000.zip";
-  }
-  {
-    name = "Belanosima-2.000.zip";
-    url = "https://dev-www.libreoffice.org/src/Belanosima-2.000.zip";
-    sha256 = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449";
-    md5 = "";
-    md5name = "9c30e9e7cdb0797b651113a77f6b789659b8d8598a466b2ba92754e9dec30449-Belanosima-2.000.zip";
-  }
-  {
-    name = "Caprasimo-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Caprasimo-1.001.zip";
-    sha256 = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b";
-    md5 = "";
-    md5name = "f066d27cfc99b6601083be102d08b4039da8d2834e2795aabd890f16c6fd1b9b-Caprasimo-1.001.zip";
-  }
-  {
-    name = "Lugrasimo-1.001.zip";
-    url = "https://dev-www.libreoffice.org/src/Lugrasimo-1.001.zip";
-    sha256 = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503";
-    md5 = "";
-    md5name = "db24dff31e8ddf6a113556c947a219f9534b072852e9ce2079a08c94854a7503-Lugrasimo-1.001.zip";
-  }
-  {
-    name = "Lumanosimo-1.010.zip";
-    url = "https://dev-www.libreoffice.org/src/Lumanosimo-1.010.zip";
-    sha256 = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f";
-    md5 = "";
-    md5name = "d4545ad6afded9a55d9a7728cfc7453cf5637861db87aafe0a730676a0cb960f-Lumanosimo-1.010.zip";
-  }
-  {
-    name = "Lunasima-2.009.zip";
-    url = "https://dev-www.libreoffice.org/src/Lunasima-2.009.zip";
-    sha256 = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393";
-    md5 = "";
-    md5name = "4302809cf4b95b481bec53de87484d919b391c90a518d065f6c775fd435a5393-Lunasima-2.009.zip";
-  }
-  {
-    name = "libfreehand-0.1.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libfreehand-0.1.2.tar.xz";
-    sha256 = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac";
-    md5 = "";
-    md5name = "0e422d1564a6dbf22a9af598535425271e583514c0f7ba7d9091676420de34ac-libfreehand-0.1.2.tar.xz";
-  }
-  {
-    name = "freetype-2.14.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/freetype-2.14.1.tar.xz";
-    sha256 = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc";
-    md5 = "";
-    md5name = "32427e8c471ac095853212a37aef816c60b42052d4d9e48230bab3bdf2936ccc-freetype-2.14.1.tar.xz";
-  }
-  {
-    name = "frozen-1.2.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/frozen-1.2.0.tar.gz";
-    sha256 = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823";
-    md5 = "";
-    md5name = "ed8339c017d7c5fe019ac2c642477f435278f0dc643c1d69d3f3b1e95915e823-frozen-1.2.0.tar.gz";
-  }
-  {
-    name = "glm-1.0.2.zip";
-    url = "https://dev-www.libreoffice.org/src/glm-1.0.2.zip";
-    sha256 = "be64032585415ca7dbea0d614915bb8eec012adf7b4d4fea7ff6b5bd3e0b906a";
-    md5 = "";
-    md5name = "be64032585415ca7dbea0d614915bb8eec012adf7b4d4fea7ff6b5bd3e0b906a-glm-1.0.2.zip";
-  }
-  {
-    name = "gpgme-1.24.3.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/gpgme-1.24.3.tar.bz2";
-    sha256 = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd";
-    md5 = "";
-    md5name = "bfc17f5bd1b178c8649fdd918956d277080f33df006a2dc40acdecdce68c50dd-gpgme-1.24.3.tar.bz2";
-  }
-  {
-    name = "graphite2-minimal-1.3.14.tgz";
-    url = "https://dev-www.libreoffice.org/src/graphite2-minimal-1.3.14.tgz";
-    sha256 = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc";
-    md5 = "";
-    md5name = "b8e892d8627c41888ff121e921455b9e2d26836978f2359173d19825da62b8fc-graphite2-minimal-1.3.14.tgz";
-  }
-  {
-    name = "harfbuzz-12.3.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/harfbuzz-12.3.0.tar.xz";
-    sha256 = "8660ebd3c27d9407fc8433b5d172bafba5f0317cb0bb4339f28e5370c93d42b7";
-    md5 = "";
-    md5name = "8660ebd3c27d9407fc8433b5d172bafba5f0317cb0bb4339f28e5370c93d42b7-harfbuzz-12.3.0.tar.xz";
-  }
-  {
-    name = "hsqldb_1_8_0.zip";
-    url = "https://dev-www.libreoffice.org/src/17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
-    sha256 = "d30b13f4ba2e3b6a2d4f020c0dee0a9fb9fc6fbcc2d561f36b78da4bf3802370";
-    md5 = "17410483b5b5f267aa18b7e00b65e6e0";
-    md5name = "17410483b5b5f267aa18b7e00b65e6e0-hsqldb_1_8_0.zip";
-  }
-  {
-    name = "hunspell-1.7.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/hunspell-1.7.2.tar.gz";
-    sha256 = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8";
-    md5 = "";
-    md5name = "11ddfa39afe28c28539fe65fc4f1592d410c1e9b6dd7d8a91ca25d85e9ec65b8-hunspell-1.7.2.tar.gz";
-  }
-  {
-    name = "hyphen-2.8.8.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
-    sha256 = "304636d4eccd81a14b6914d07b84c79ebb815288c76fe027b9ebff6ff24d5705";
-    md5 = "5ade6ae2a99bc1e9e57031ca88d36dad";
-    md5name = "5ade6ae2a99bc1e9e57031ca88d36dad-hyphen-2.8.8.tar.gz";
-  }
-  {
-    name = "IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-    sha256 = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023";
-    md5 = "";
-    md5name = "0e279003f5199f80031c6dcd08f79d6f65a0505139160e7df0d09b226bff4023-IAccessible2-1.3+git20231013.3d8c7f0.tar.gz";
-  }
-  {
-    name = "icu4c-77_1-src.tgz";
-    url = "https://dev-www.libreoffice.org/src/icu4c-77_1-src.tgz";
-    sha256 = "588e431f77327c39031ffbb8843c0e3bc122c211374485fa87dc5f3faff24061";
-    md5 = "";
-    md5name = "588e431f77327c39031ffbb8843c0e3bc122c211374485fa87dc5f3faff24061-icu4c-77_1-src.tgz";
-  }
-  {
-    name = "icu4c-77_1-data.zip";
-    url = "https://dev-www.libreoffice.org/src/icu4c-77_1-data.zip";
-    sha256 = "1e08bfafa442260ccabf9a872d4eab12de813d42b90769df056bab032b37e1d3";
-    md5 = "";
-    md5name = "1e08bfafa442260ccabf9a872d4eab12de813d42b90769df056bab032b37e1d3-icu4c-77_1-data.zip";
-  }
-  {
-    name = "Java-WebSocket-1.6.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/Java-WebSocket-1.6.0.tar.gz";
-    sha256 = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728";
-    md5 = "";
-    md5name = "f3ce29efde338707241d47ab4784b19a1e3658bfa0564b5bc5f80c27e5118728-Java-WebSocket-1.6.0.tar.gz";
-  }
-  {
-    name = "flow-engine-0.9.4.zip";
-    url = "https://dev-www.libreoffice.org/src/ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
-    sha256 = "233f66e8d25c5dd971716d4200203a612a407649686ef3b52075d04b4c9df0dd";
-    md5 = "ba2930200c9f019c2d93a8c88c651a0f";
-    md5name = "ba2930200c9f019c2d93a8c88c651a0f-flow-engine-0.9.4.zip";
-  }
-  {
-    name = "flute-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
-    sha256 = "1b5b24f7bc543c0362b667692f78db8bab4ed6dafc6172f104d0bd3757d8a133";
-    md5 = "d8bd5eed178db6e2b18eeed243f85aa8";
-    md5name = "d8bd5eed178db6e2b18eeed243f85aa8-flute-1.1.6.zip";
-  }
-  {
-    name = "libbase-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
-    sha256 = "75c80359c9ce343c20aab8a36a45cb3b9ee7c61cf92c13ae45399d854423a9ba";
-    md5 = "eeb2c7ddf0d302fba4bfc6e97eac9624";
-    md5name = "eeb2c7ddf0d302fba4bfc6e97eac9624-libbase-1.1.6.zip";
-  }
-  {
-    name = "libfonts-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
-    sha256 = "e0531091787c0f16c83965fdcbc49162c059d7f0c64669e7f119699321549743";
-    md5 = "3bdf40c0d199af31923e900d082ca2dd";
-    md5name = "3bdf40c0d199af31923e900d082ca2dd-libfonts-1.1.6.zip";
-  }
-  {
-    name = "libformula-1.1.7.zip";
-    url = "https://dev-www.libreoffice.org/src/3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
-    sha256 = "5826d1551bf599b85742545f6e01a0079b93c1b2c8434bf409eddb3a29e4726b";
-    md5 = "3404ab6b1792ae5f16bbd603bd1e1d03";
-    md5name = "3404ab6b1792ae5f16bbd603bd1e1d03-libformula-1.1.7.zip";
-  }
-  {
-    name = "liblayout-0.2.10.zip";
-    url = "https://dev-www.libreoffice.org/src/db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
-    sha256 = "e1fb87f3f7b980d33414473279615c4644027e013012d156efa538bc2b031772";
-    md5 = "db60e4fde8dd6d6807523deb71ee34dc";
-    md5name = "db60e4fde8dd6d6807523deb71ee34dc-liblayout-0.2.10.zip";
-  }
-  {
-    name = "libloader-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
-    sha256 = "3d853b19b1d94a6efa69e7af90f7f2b09ecf302913bee3da796c15ecfebcfac8";
-    md5 = "97b2d4dba862397f446b217e2b623e71";
-    md5name = "97b2d4dba862397f446b217e2b623e71-libloader-1.1.6.zip";
-  }
-  {
-    name = "librepository-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
-    sha256 = "abe2c57ac12ba45d83563b02e240fa95d973376de2f720aab8fe11f2e621c095";
-    md5 = "8ce2fcd72becf06c41f7201d15373ed9";
-    md5name = "8ce2fcd72becf06c41f7201d15373ed9-librepository-1.1.6.zip";
-  }
-  {
-    name = "libserializer-1.1.6.zip";
-    url = "https://dev-www.libreoffice.org/src/f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
-    sha256 = "05640a1f6805b2b2d7e2cb9c50db9a5cb084e3c52ab1a71ce015239b4a1d4343";
-    md5 = "f94d9870737518e3b597f9265f4e9803";
-    md5name = "f94d9870737518e3b597f9265f4e9803-libserializer-1.1.6.zip";
-  }
-  {
-    name = "libxml-1.1.7.zip";
-    url = "https://dev-www.libreoffice.org/src/ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
-    sha256 = "7d2797fe9f79a77009721e3f14fa4a1dec17a6d706bdc93f85f1f01d124fab66";
-    md5 = "ace6ab49184e329db254e454a010f56d";
-    md5name = "ace6ab49184e329db254e454a010f56d-libxml-1.1.7.zip";
-  }
-  {
-    name = "sacjava-1.3.zip";
-    url = "https://dev-www.libreoffice.org/src/39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
-    sha256 = "085f2112c51fa8c1783fac12fbd452650596415121348393bb51f0f7e85a9045";
-    md5 = "39bb3fcea1514f1369fcfc87542390fd";
-    md5name = "39bb3fcea1514f1369fcfc87542390fd-sacjava-1.3.zip";
-  }
-  {
-    name = "libjpeg-turbo-3.1.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libjpeg-turbo-3.1.3.tar.gz";
-    sha256 = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5";
-    md5 = "";
-    md5name = "3a13a5ba767dc8264bc40b185e41368a80d5d5f945944d1dbaa4b2fb0099f4e5-libjpeg-turbo-3.1.3.tar.gz";
-  }
-  {
-    name = "language-subtag-registry-2025-08-25.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/language-subtag-registry-2025-08-25.tar.bz2";
-    sha256 = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39";
-    md5 = "";
-    md5name = "9b008d21f97bbf37c5aefd07805ff5500524bccbe8c39d623e184b1ed425ff39-language-subtag-registry-2025-08-25.tar.bz2";
-  }
-  {
-    name = "lcms2-2.18.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lcms2-2.18.tar.gz";
-    sha256 = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347";
-    md5 = "";
-    md5name = "ee67be3566f459362c1ee094fde2c159d33fa0390aa4ed5f5af676f9e5004347-lcms2-2.18.tar.gz";
-  }
-  {
-    name = "libassuan-3.0.2.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libassuan-3.0.2.tar.bz2";
-    sha256 = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6";
-    md5 = "";
-    md5name = "d2931cdad266e633510f9970e1a2f346055e351bb19f9b78912475b8074c36f6-libassuan-3.0.2.tar.bz2";
-  }
-  {
-    name = "libatomic_ops-7.8.4.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libatomic_ops-7.8.4.tar.gz";
-    sha256 = "2356e002e80ef695875e971d6a4fd8c61ca5c6fa4fd1bf31cce54a269c8bfcd5";
-    md5 = "";
-    md5name = "2356e002e80ef695875e971d6a4fd8c61ca5c6fa4fd1bf31cce54a269c8bfcd5-libatomic_ops-7.8.4.tar.gz";
-  }
-  {
-    name = "libeot-0.01.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libeot-0.01.tar.bz2";
-    sha256 = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a";
-    md5 = "";
-    md5name = "cf5091fa8e7dcdbe667335eb90a2cfdd0a3fe8f8c7c8d1ece44d9d055736a06a-libeot-0.01.tar.bz2";
-  }
-  {
-    name = "libexttextcat-3.4.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libexttextcat-3.4.7.tar.xz";
-    sha256 = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd";
-    md5 = "";
-    md5name = "df0a59d413a5b202573d8d4f5159e33a8538da4f8e8e60979facc64d6290cebd-libexttextcat-3.4.7.tar.xz";
-  }
-  {
-    name = "libffi-3.5.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libffi-3.5.2.tar.gz";
-    sha256 = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc";
-    md5 = "";
-    md5name = "f3a3082a23b37c293a4fcd1053147b371f2ff91fa7ea1b2a52e335676bac82dc-libffi-3.5.2.tar.gz";
-  }
-  {
-    name = "libgpg-error-1.56.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/libgpg-error-1.56.tar.bz2";
-    sha256 = "82c3d2deb4ad96ad3925d6f9f124fe7205716055ab50e291116ef27975d169c0";
-    md5 = "";
-    md5name = "82c3d2deb4ad96ad3925d6f9f124fe7205716055ab50e291116ef27975d169c0-libgpg-error-1.56.tar.bz2";
-  }
-  {
-    name = "liblangtag-0.6.8.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/liblangtag-0.6.8.tar.bz2";
-    sha256 = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2";
-    md5 = "";
-    md5name = "a96975b79ddd8fef6d9295c083fe3f1afa1a8898a57235d4069255ade44e5cf2-liblangtag-0.6.8.tar.bz2";
-  }
-  {
-    name = "libnumbertext-1.0.11.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libnumbertext-1.0.11.tar.xz";
-    sha256 = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0";
-    md5 = "";
-    md5name = "5dcb4db3b2340f81f601ce86d8d76b69e34d70f84f804192c901e4b7f84d5fb0-libnumbertext-1.0.11.tar.xz";
-  }
-  {
-    name = "ltm-1.3.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/ltm-1.3.0.tar.xz";
-    sha256 = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08";
-    md5 = "";
-    md5name = "296272d93435991308eb73607600c034b558807a07e829e751142e65ccfa9d08-ltm-1.3.0.tar.xz";
-  }
-  {
-    name = "libwebp-1.6.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/libwebp-1.6.0.tar.gz";
-    sha256 = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564";
-    md5 = "";
-    md5name = "e4ab7009bf0629fd11982d4c2aa83964cf244cffba7347ecd39019a9e38c4564-libwebp-1.6.0.tar.gz";
-  }
-  {
-    name = "xmlsec1-1.3.9.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/xmlsec1-1.3.9.tar.gz";
-    sha256 = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f";
-    md5 = "";
-    md5name = "a631c8cd7a6b86e6adb9f5b935d45a9cf9768b3cb090d461e8eb9d043cf9b62f-xmlsec1-1.3.9.tar.gz";
-  }
-  {
-    name = "libxml2-2.14.6.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxml2-2.14.6.tar.xz";
-    sha256 = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a";
-    md5 = "";
-    md5name = "7ce458a0affeb83f0b55f1f4f9e0e55735dbfc1a9de124ee86fb4a66b597203a-libxml2-2.14.6.tar.xz";
-  }
-  {
-    name = "libxslt-1.1.45.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libxslt-1.1.45.tar.xz";
-    sha256 = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e";
-    md5 = "";
-    md5name = "9acfe68419c4d06a45c550321b3212762d92f41465062ca4ea19e632ee5d216e-libxslt-1.1.45.tar.xz";
-  }
-  {
-    name = "lp_solve_5.5.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
-    sha256 = "171816288f14215c69e730f7a4f1c325739873e21f946ff83884b350574e6695";
-    md5 = "26b3e95ddf3d9c077c480ea45874b3b8";
-    md5name = "26b3e95ddf3d9c077c480ea45874b3b8-lp_solve_5.5.tar.gz";
-  }
-  {
-    name = "lxml-6.0.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/lxml-6.0.2.tar.gz";
-    sha256 = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62";
-    md5 = "";
-    md5name = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62-lxml-6.0.2.tar.gz";
-  }
-  {
-    name = "mariadb-connector-c-3.3.18-src.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mariadb-connector-c-3.3.18-src.tar.gz";
-    sha256 = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5";
-    md5 = "";
-    md5name = "292c0f2e6ce5cb6f1217f3a53c72f792e55fb20393e00924b11943e2f9f6e9d5-mariadb-connector-c-3.3.18-src.tar.gz";
-  }
-  {
-    name = "mdds-3.1.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mdds-3.1.0.tar.xz";
-    sha256 = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c";
-    md5 = "";
-    md5name = "ca295f4c86968a7eb1f5d503ff7ae180e6605210cfb26d01658be42048c0924c-mdds-3.1.0.tar.xz";
-  }
-  {
-    name = "mDNSResponder-878.200.35.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/mDNSResponder-878.200.35.tar.gz";
-    sha256 = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0";
-    md5 = "";
-    md5name = "e777b4d7dbf5eb1552cb80090ad1ede319067ab6e45e3990d68aabf6e8b3f5a0-mDNSResponder-878.200.35.tar.gz";
-  }
-  {
-    name = "meson-1.8.3.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/meson-1.8.3.tar.gz";
-    sha256 = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf";
-    md5 = "";
-    md5name = "f118aa910fc0a137cc2dd0122232dbf82153d9a12fb5b0f5bb64896f6a157abf-meson-1.8.3.tar.gz";
-  }
-  {
-    name = "libmspub-0.1.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmspub-0.1.4.tar.xz";
-    sha256 = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba";
-    md5 = "";
-    md5name = "ef36c1a1aabb2ba3b0bedaaafe717bf4480be2ba8de6f3894be5fd3702b013ba-libmspub-0.1.4.tar.xz";
-  }
-  {
-    name = "libmwaw-0.3.22.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libmwaw-0.3.22.tar.xz";
-    sha256 = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32";
-    md5 = "";
-    md5name = "a1a39ffcea3ff2a7a7aae0c23877ddf4918b554bf82b0de5d7ce8e7f61ea8e32-libmwaw-0.3.22.tar.xz";
-  }
-  {
-    name = "mythes-1.2.5.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/mythes-1.2.5.tar.xz";
-    sha256 = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d";
-    md5 = "";
-    md5name = "19279f70707bbe5ffa619f2dc319f888cec0c4a8d339dc0a21330517bd6f521d-mythes-1.2.5.tar.xz";
-  }
-  {
-    name = "nss-3.118.1-with-nspr-4.37.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/nss-3.118.1-with-nspr-4.37.tar.gz";
-    sha256 = "9e1f7da9f4e5e3bdfd73f7dc2c618d6125a12354aadaeedbb35af3699bc03e15";
-    md5 = "";
-    md5name = "9e1f7da9f4e5e3bdfd73f7dc2c618d6125a12354aadaeedbb35af3699bc03e15-nss-3.118.1-with-nspr-4.37.tar.gz";
-  }
-  {
-    name = "libodfgen-0.1.8.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libodfgen-0.1.8.tar.xz";
-    sha256 = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625";
-    md5 = "";
-    md5name = "55200027fd46623b9bdddd38d275e7452d1b0ff8aeddcad6f9ae6dc25f610625-libodfgen-0.1.8.tar.xz";
-  }
-  {
-    name = "odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-    sha256 = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0";
-    md5 = "";
-    md5name = "d55495ab3a86544650587de2a72180ddf8bfc6376d14ddfa923992dbc86a06e0-odfvalidator-0.9.0-RC2-SNAPSHOT-jar-with-dependencies-2726ab578664434a545f8379a01a9faffac0ae73.jar";
-  }
-  {
-    name = "officeotron-0.8.4.jar";
-    url = "https://dev-www.libreoffice.org/src/../extern/officeotron-0.8.4.jar";
-    sha256 = "567b9579510969e34085ed30995d87b27a11584f03711d7fc9b7ec2e1cea36c5";
-    md5 = "";
-    md5name = "567b9579510969e34085ed30995d87b27a11584f03711d7fc9b7ec2e1cea36c5-officeotron-0.8.4.jar";
-  }
-  {
-    name = "onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-    sha256 = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90";
-    md5 = "";
-    md5name = "37206cf981e8409d048b59ac5839621ea107ff49af72beb9d7769a2f41da8d90-onlineupdate-c003be8b9727672e7d30972983b375f4c200233f-2.tar.xz";
-  }
-  {
-    name = "openldap-2.6.10.tgz";
-    url = "https://dev-www.libreoffice.org/src/openldap-2.6.10.tgz";
-    sha256 = "c065f04aad42737aebd60b2fe4939704ac844266bc0aeaa1609f0cad987be516";
-    md5 = "";
-    md5name = "c065f04aad42737aebd60b2fe4939704ac844266bc0aeaa1609f0cad987be516-openldap-2.6.10.tgz";
-  }
-  {
-    name = "openssl-3.0.19.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/openssl-3.0.19.tar.gz";
-    sha256 = "fa5a4143b8aae18be53ef2f3caf29a2e0747430b8bc74d32d88335b94ab63072";
-    md5 = "";
-    md5name = "fa5a4143b8aae18be53ef2f3caf29a2e0747430b8bc74d32d88335b94ab63072-openssl-3.0.19.tar.gz";
-  }
-  {
-    name = "liborcus-0.20.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/liborcus-0.20.1.tar.xz";
-    sha256 = "ec27f30e8445a2a3f307f7e829fc446fd48193150b7f8f23bb5bfb25ec6e4e27";
-    md5 = "";
-    md5name = "ec27f30e8445a2a3f307f7e829fc446fd48193150b7f8f23bb5bfb25ec6e4e27-liborcus-0.20.1.tar.xz";
-  }
-  {
-    name = "libpagemaker-0.0.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpagemaker-0.0.4.tar.xz";
-    sha256 = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d";
-    md5 = "";
-    md5name = "66adacd705a7d19895e08eac46d1e851332adf2e736c566bef1164e7a442519d-libpagemaker-0.0.4.tar.xz";
-  }
-  {
-    name = "pdfium-7012.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/pdfium-7012.tar.bz2";
-    sha256 = "e647ca4fcc2c91d9dca717452e1b1be1ab6155ac4977dca716041652c7b10bdd";
-    md5 = "";
-    md5name = "e647ca4fcc2c91d9dca717452e1b1be1ab6155ac4977dca716041652c7b10bdd-pdfium-7012.tar.bz2";
-  }
-  {
-    name = "pixman-0.42.2.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/pixman-0.42.2.tar.gz";
-    sha256 = "ea1480efada2fd948bc75366f7c349e1c96d3297d09a3fe62626e38e234a625e";
-    md5 = "";
-    md5name = "ea1480efada2fd948bc75366f7c349e1c96d3297d09a3fe62626e38e234a625e-pixman-0.42.2.tar.gz";
-  }
-  {
-    name = "libpng-1.6.55.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libpng-1.6.55.tar.xz";
-    sha256 = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d";
-    md5 = "";
-    md5name = "d925722864837ad5ae2a82070d4b2e0603dc72af44bd457c3962298258b8e82d-libpng-1.6.55.tar.xz";
-  }
-  {
-    name = "tiff-4.7.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/tiff-4.7.1.tar.xz";
-    sha256 = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba";
-    md5 = "";
-    md5name = "b92017489bdc1db3a4c97191aa4b75366673cb746de0dce5d7a749d5954681ba-tiff-4.7.1.tar.xz";
-  }
-  {
-    name = "poppler-25.12.0.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/poppler-25.12.0.tar.xz";
-    sha256 = "c18b40eb36b1a0c5b86e29ca054bf0770304583da4f2cdd42fe86eca6a20de48";
-    md5 = "";
-    md5name = "c18b40eb36b1a0c5b86e29ca054bf0770304583da4f2cdd42fe86eca6a20de48-poppler-25.12.0.tar.xz";
-  }
-  {
-    name = "poppler-data-0.4.12.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/poppler-data-0.4.12.tar.gz";
-    sha256 = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74";
-    md5 = "";
-    md5name = "c835b640a40ce357e1b83666aabd95edffa24ddddd49b8daff63adb851cdab74-poppler-data-0.4.12.tar.gz";
-  }
-  {
-    name = "postgresql-15.16.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/postgresql-15.16.tar.bz2";
-    sha256 = "695ee29a77be1f5010e10f3667696f29871587f7aa311eadc1f809bea287cf48";
-    md5 = "";
-    md5name = "695ee29a77be1f5010e10f3667696f29871587f7aa311eadc1f809bea287cf48-postgresql-15.16.tar.bz2";
-  }
-  {
-    name = "Python-3.11.14.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/Python-3.11.14.tar.xz";
-    sha256 = "8d3ed8ec5c88c1c95f5e558612a725450d2452813ddad5e58fdb1a53b1209b78";
-    md5 = "";
-    md5name = "8d3ed8ec5c88c1c95f5e558612a725450d2452813ddad5e58fdb1a53b1209b78-Python-3.11.14.tar.xz";
-  }
-  {
-    name = "python.3.12.8.nupkg";
-    url = "https://dev-www.libreoffice.org/src/python.3.12.8.nupkg";
-    sha256 = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d";
-    md5 = "";
-    md5name = "406856be971d957e0bee7a5cefe20a5ec78d70a495e9e33cd0e53d31faec049d-python.3.12.8.nupkg";
-  }
-  {
-    name = "libqxp-0.0.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libqxp-0.0.2.tar.xz";
-    sha256 = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c";
-    md5 = "";
-    md5name = "e137b6b110120a52c98edd02ebdc4095ee08d0d5295a94316a981750095a945c-libqxp-0.0.2.tar.xz";
-  }
-  {
-    name = "raptor2-2.0.16.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/raptor2-2.0.16.tar.gz";
-    sha256 = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680";
-    md5 = "";
-    md5name = "089db78d7ac982354bdbf39d973baf09581e6904ac4c92a98c5caadb3de44680-raptor2-2.0.16.tar.gz";
-  }
-  {
-    name = "rasqal-0.9.33.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
-    sha256 = "6924c9ac6570bd241a9669f83b467c728a322470bf34f4b2da4f69492ccfd97c";
-    md5 = "1f5def51ca0026cd192958ef07228b52";
-    md5name = "1f5def51ca0026cd192958ef07228b52-rasqal-0.9.33.tar.gz";
-  }
-  {
-    name = "redland-1.0.17.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
-    sha256 = "de1847f7b59021c16bdc72abb4d8e2d9187cd6124d69156f3326dd34ee043681";
-    md5 = "e5be03eda13ef68aabab6e42aa67715e";
-    md5name = "e5be03eda13ef68aabab6e42aa67715e-redland-1.0.17.tar.gz";
-  }
-  {
-    name = "librevenge-0.0.5.tar.bz2";
-    url = "https://dev-www.libreoffice.org/src/librevenge-0.0.5.tar.bz2";
-    sha256 = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5";
-    md5 = "";
-    md5name = "5892ca6796f7a2a93d580832e907e849b19d980b40d326a283b18877ab6de0c5-librevenge-0.0.5.tar.bz2";
-  }
-  {
-    name = "rhino-1.7.15.1.zip";
-    url = "https://dev-www.libreoffice.org/src/rhino-1.7.15.1.zip";
-    sha256 = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad";
-    md5 = "";
-    md5name = "65599965d82c0e60332601d511dacb0241e796cabfa5550c72bb80c4bf89e8ad-rhino-1.7.15.1.zip";
-  }
-  {
-    name = "skia-m136-28685d899b0a35894743e2cedad4c9f525e90e1e.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/skia-m136-28685d899b0a35894743e2cedad4c9f525e90e1e.tar.xz";
-    sha256 = "2384f5f44a0b714d8dc78923fdf17453ab5a1808ca638154e3e27b361531db25";
-    md5 = "";
-    md5name = "2384f5f44a0b714d8dc78923fdf17453ab5a1808ca638154e3e27b361531db25-skia-m136-28685d899b0a35894743e2cedad4c9f525e90e1e.tar.xz";
-  }
-  {
-    name = "libstaroffice-0.0.7.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libstaroffice-0.0.7.tar.xz";
-    sha256 = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db";
-    md5 = "";
-    md5name = "f94fb0ad8216f97127bedef163a45886b43c62deac5e5b0f5e628e234220c8db-libstaroffice-0.0.7.tar.xz";
-  }
-  {
-    name = "twaindsm_2.4.1.orig.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/twaindsm_2.4.1.orig.tar.gz";
-    sha256 = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6";
-    md5 = "";
-    md5name = "82c818be771f242388457aa8c807e4b52aa84dc22b21c6c56184a6b4cbb085e6-twaindsm_2.4.1.orig.tar.gz";
-  }
-  {
-    name = "libvisio-0.1.10.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libvisio-0.1.10.tar.xz";
-    sha256 = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472";
-    md5 = "";
-    md5name = "9e9eff75112d4d92d92262ad7fc2599c21e26f8fc5ba54900efdc83c0501e472-libvisio-0.1.10.tar.xz";
-  }
-  {
-    name = "libwpd-0.10.3.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwpd-0.10.3.tar.xz";
-    sha256 = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09";
-    md5 = "";
-    md5name = "2465b0b662fdc5d4e3bebcdc9a79027713fb629ca2bff04a3c9251fdec42dd09-libwpd-0.10.3.tar.xz";
-  }
-  {
-    name = "libwpg-0.3.4.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwpg-0.3.4.tar.xz";
-    sha256 = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3";
-    md5 = "";
-    md5name = "b55fda9440d1e070630eb2487d8b8697cf412c214a27caee9df69cec7c004de3-libwpg-0.3.4.tar.xz";
-  }
-  {
-    name = "libwps-0.4.14.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libwps-0.4.14.tar.xz";
-    sha256 = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de";
-    md5 = "";
-    md5name = "365b968e270e85a8469c6b160aa6af5619a4e6c995dbb04c1ecc1b4dd13e80de-libwps-0.4.14.tar.xz";
-  }
-  {
-    name = "xsltml_2.1.2.zip";
-    url = "https://dev-www.libreoffice.org/src/a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
-    sha256 = "75823776fb51a9c526af904f1503a7afaaab900fba83eda64f8a41073724c870";
-    md5 = "a7983f859eafb2677d7ff386a023bc40";
-    md5name = "a7983f859eafb2677d7ff386a023bc40-xsltml_2.1.2.zip";
-  }
-  {
-    name = "zlib-1.3.1.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/zlib-1.3.1.tar.xz";
-    sha256 = "38ef96b8dfe510d42707d9c781877914792541133e1870841463bfa73f883e32";
-    md5 = "";
-    md5name = "38ef96b8dfe510d42707d9c781877914792541133e1870841463bfa73f883e32-zlib-1.3.1.tar.xz";
-  }
-  {
-    name = "zstd-1.5.7.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zstd-1.5.7.tar.gz";
-    sha256 = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3";
-    md5 = "";
-    md5name = "eb33e51f49a15e023950cd7825ca74a4a2b43db8354825ac24fc1b7ee09e6fa3-zstd-1.5.7.tar.gz";
-  }
-  {
-    name = "libzmf-0.0.2.tar.xz";
-    url = "https://dev-www.libreoffice.org/src/libzmf-0.0.2.tar.xz";
-    sha256 = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22";
-    md5 = "";
-    md5name = "27051a30cb057fdb5d5de65a1f165c7153dc76e27fe62251cbb86639eb2caf22-libzmf-0.0.2.tar.xz";
-  }
-  {
-    name = "zxcvbn-c-2.6.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zxcvbn-c-2.6.tar.gz";
-    sha256 = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a";
-    md5 = "";
-    md5name = "11e39f6776f9c82c68b2acb94336e32697d4ab6cdb4ac16f9583ccbdd735113a-zxcvbn-c-2.6.tar.gz";
-  }
-  {
-    name = "zxing-cpp-2.3.0.tar.gz";
-    url = "https://dev-www.libreoffice.org/src/zxing-cpp-2.3.0.tar.gz";
-    sha256 = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba";
-    md5 = "";
-    md5name = "64e4139103fdbc57752698ee15b5f0b0f7af9a0331ecbdc492047e0772c417ba-zxing-cpp-2.3.0.tar.gz";
-  }
-]
diff --git a/pkgs/applications/office/libreoffice/src-still/help.nix b/pkgs/applications/office/libreoffice/src-still/help.nix
deleted file mode 100644
index ab003694eecf..000000000000
--- a/pkgs/applications/office/libreoffice/src-still/help.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "1wn5qv1xblv8bff9zf484xi76ycsjswm93p4v09n42j10ai9qhxn";
-  url = "https://download.documentfoundation.org/libreoffice/src/25.8.5/libreoffice-help-25.8.5.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-still/main.nix b/pkgs/applications/office/libreoffice/src-still/main.nix
deleted file mode 100644
index f2b1480c1365..000000000000
--- a/pkgs/applications/office/libreoffice/src-still/main.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "1bwiqwr98jhjlxphw8q0zlbrfn6ihk0s3izanskjm1lqs27xqqvz";
-  url = "https://download.documentfoundation.org/libreoffice/src/25.8.5/libreoffice-25.8.5.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-still/translations.nix b/pkgs/applications/office/libreoffice/src-still/translations.nix
deleted file mode 100644
index 0eec005061f3..000000000000
--- a/pkgs/applications/office/libreoffice/src-still/translations.nix
+++ /dev/null
@@ -1,5 +0,0 @@
-{ fetchurl, ... }:
-fetchurl {
-  sha256 = "0im4g4gxx4zvv0csdcmzinm0vp8lxpz57dlclhnbxkasnh1y9vji";
-  url = "https://download.documentfoundation.org/libreoffice/src/25.8.5/libreoffice-translations-25.8.5.2.tar.xz";
-}
diff --git a/pkgs/applications/office/libreoffice/src-still/version.nix b/pkgs/applications/office/libreoffice/src-still/version.nix
deleted file mode 100644
index 6efa4dc1080d..000000000000
--- a/pkgs/applications/office/libreoffice/src-still/version.nix
+++ /dev/null
@@ -1 +0,0 @@
-"25.8.5.2"
diff --git a/pkgs/applications/office/libreoffice/update.sh b/pkgs/applications/office/libreoffice/update.sh
index e48ea4cfd5ee..7860a10ace78 100755
--- a/pkgs/applications/office/libreoffice/update.sh
+++ b/pkgs/applications/office/libreoffice/update.sh
@@ -9,11 +9,9 @@ echoerr got fname $fname
 shift
 
 variant="$1"
-# See comment near version_major variable
-if [[ $variant == fresh ]]; then
-    head_tail=head
-elif [[ $variant == still ]]; then
-    head_tail=tail
+# not doing anything but checking correctness right now
+if [[ $variant == stable ]]; then
+    true
 elif [[ $variant == collabora ]]; then
     true
 elif [[ $variant == collabora-coda ]]; then
@@ -31,16 +29,16 @@ mkdir -p "$(dirname $fname)/src-$variant"
 cd "$(dirname $fname)/src-$variant"
 
 case $variant in
-(fresh|still)
+(stable)
     # The pup command prints both fresh and still versions one after another, and
     # we use either head -1 or tail -1 to get the right version, per the if elif
     # above.
-    version_major="$(curl --silent https://www.libreoffice.org/download/download-libreoffice/ |\
-        pup '.dl_version_number text{}' | $head_tail -1)"
-    echoerr got from website ${variant}_version $version_major
+    version_major="$(curl --silent https://www.libreoffice.org/download/ |\
+        pup '.version_heading' 'text{}' | xargs)"
+    echoerr got from website ${variant}_version "[[$version_major]]"
     baseurl=https://download.documentfoundation.org/libreoffice/src/$version_major
     tarballs=($(curl --silent $baseurl/ |\
-        pup 'table json{}' |\
+        pup 'table' 'json{}' |\
         jq --raw-output '.. | .href? | strings' |\
         grep "$version_major.*.tar.xz$"))
 
diff --git a/pkgs/applications/office/libreoffice/wrapper.nix b/pkgs/applications/office/libreoffice/wrapper.nix
index e66d6fa895f4..ad9f219dc14b 100644
--- a/pkgs/applications/office/libreoffice/wrapper.nix
+++ b/pkgs/applications/office/libreoffice/wrapper.nix
@@ -131,6 +131,11 @@ let
 in
 runCommand "${unwrapped.name}-wrapped"
   {
+
+    # Not sure if meaningful for runCommand, but nixpkgs-vet demands this anyway
+    __structuredAttrs = true;
+    strictDeps = true;
+
     inherit (unwrapped) meta pname version;
     paths = [ unwrapped ];
     nativeBuildInputs = [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 491d407c1245..6245dddb7757 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1315,12 +1315,22 @@ mapAliases {
   libquotient = throw "'libquotient' for qt5 was removed as upstream removed qt5 support. Consider explicitly upgrading to qt6 'libquotient'"; # Converted to throw 2025-07-04
   LibreArp = throw "'LibreArp' has been renamed to/replaced by 'librearp'"; # Converted to throw 2025-10-27
   LibreArp-lv2 = throw "'LibreArp-lv2' has been renamed to/replaced by 'librearp-lv2'"; # Converted to throw 2025-10-27
+  ####
+  # LibreOffice related aliases
+  # Cannot order them usefully due to editorconfig
+  libreoffice-fresh = warnAlias "LibreOffice upstream has changed the versioning, please use use `libreoffice-stable`" libreoffice-stable; # Added 2026-08-11
   libreoffice-qt6 = libreoffice-qt; # Added 2025-08-30
   libreoffice-qt6-fresh = libreoffice-qt-fresh; # Added 2025-08-30
   libreoffice-qt6-fresh-unwrapped = libreoffice-qt-fresh.unwrapped; # Added 2025-08-30
   libreoffice-qt6-still = libreoffice-qt-still; # Added 2025-08-30
   libreoffice-qt6-still-unwrapped = libreoffice-qt-still.unwrapped; # Added 2025-08-30
   libreoffice-qt6-unwrapped = libreoffice-qt.unwrapped; # Added 2025-08-30
+  libreoffice-qt-fresh = warnAlias "LibreOffice upstream has changed the versioning, please use use `libreoffice-qt-stable`" libreoffice-qt-stable; # Added 2026-08-11
+  libreoffice-qt-fresh-unwrapped = libreoffice-qt-stable-unwrapped; # Added 2026-08-11
+  libreoffice-qt-still = warnAlias "LibreOffice upstream has changed the versioning, please use use `libreoffice-qt-stable`" libreoffice-qt-stable; # Added 2026-08-11
+  libreoffice-qt-still-unwrapped = libreoffice-qt-stable-unwrapped; # Added 2026-08-11
+  libreoffice-still = warnAlias "LibreOffice upstream has changed the versioning, please use use `libreoffice-stable`" libreoffice-stable; # Added 2026-08-11
+  ###
   librest_1_0 = warnAlias "'librest_1_0' has been renamed to/replaced by 'librest'" librest; # Added 2026-05-30
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f401dca1c03c..8f769332b745 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8907,49 +8907,30 @@ with pkgs;
 
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
-  libreoffice = hiPrio libreoffice-still;
+  libreoffice = hiPrio libreoffice-stable;
   libreoffice-unwrapped = libreoffice.unwrapped;
 
-  libreoffice-qt = hiPrio libreoffice-qt-still;
+  libreoffice-qt = hiPrio libreoffice-qt-stable;
   libreoffice-qt-unwrapped = libreoffice-qt.unwrapped;
 
-  libreoffice-qt-fresh = lowPrio (
+  libreoffice-qt-stable = lowPrio (
     callPackage ../applications/office/libreoffice/wrapper.nix {
       unwrapped = kdePackages.callPackage ../applications/office/libreoffice {
         kdeIntegration = true;
-        variant = "fresh";
+        variant = "stable";
       };
     }
   );
-  libreoffice-qt-fresh-unwrapped = libreoffice-qt-fresh.unwrapped;
+  libreoffice-qt-stable-unwrapped = libreoffice-qt-stable.unwrapped;
 
-  libreoffice-qt-still = lowPrio (
-    callPackage ../applications/office/libreoffice/wrapper.nix {
-      unwrapped = kdePackages.callPackage ../applications/office/libreoffice {
-        kdeIntegration = true;
-        variant = "still";
-      };
-    }
-  );
-  libreoffice-qt-still-unwrapped = libreoffice-qt-still.unwrapped;
-
-  libreoffice-fresh = lowPrio (
-    callPackage ../applications/office/libreoffice/wrapper.nix {
-      unwrapped = callPackage ../applications/office/libreoffice {
-        variant = "fresh";
-      };
-    }
-  );
-  libreoffice-fresh-unwrapped = libreoffice-fresh.unwrapped;
-
-  libreoffice-still = lowPrio (
+  libreoffice-stable = lowPrio (
     callPackage ../applications/office/libreoffice/wrapper.nix {
       unwrapped = callPackage ../applications/office/libreoffice {
-        variant = "still";
+        variant = "stable";
       };
     }
   );
-  libreoffice-still-unwrapped = libreoffice-still.unwrapped;
+  libreoffice-stable-unwrapped = libreoffice-stable.unwrapped;
 
   libreoffice-collabora = callPackage ../applications/office/libreoffice {
     variant = "collabora";
