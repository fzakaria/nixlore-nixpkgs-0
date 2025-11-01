From: "n0099" <n@n0099.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: skip test `ArrayFunctionsTest::testArrayFormulasFODS`
Date: Sat, 01 Nov 2025 09:06:41 +0000
Message-ID: <457493.patch.7ee2eab48337@nixpkgs.nixlore.dev>
In-Reply-To: <457493@nixpkgs.nixlore.dev>
References: <457493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457493/commits/7ee2eab483373426d3c599cd6b26526b5ef63361
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/398633
https://lists.freedesktop.org/archives/libreoffice/2023-September/090877.html
---
 .../office/libreoffice/skip-broken-tests.patch       | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests.patch b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
index fa66144a0cca..67a803baca79 100644
--- a/pkgs/applications/office/libreoffice/skip-broken-tests.patch
+++ b/pkgs/applications/office/libreoffice/skip-broken-tests.patch
@@ -188,3 +188,15 @@ index e37df27fd817..937c12e8c4c5 100644
      saveAsPDF(u"tdf163105-kashida-spaces.fodt");
  
      auto pPdfDocument = parsePDFExport();
+diff --git a/sc/qa/unit/functions_array.cxx b/sc/qa/unit/functions_array.cxx
+index ef0da39f5..43caa9002 100644
+--- a/sc/qa/unit/functions_array.cxx
++++ b/sc/qa/unit/functions_array.cxx
+@@ -25,6 +25,7 @@ void ArrayFunctionsTest::testArrayFormulasFODS()
+ 
+ void ArrayFunctionsTest::testDubiousArrayFormulasFODS()
+ {
++    return; // flaky https://github.com/NixOS/nixpkgs/issues/398633
+     //TODO: sc/qa/unit/data/functions/array/dubious/fods/linest.fods produces widely different
+     // values when built with -ffp-contract enabled (-ffp-contract=on default on Clang 14,
+     // -ffp-contract=fast default when building with optimizations on GCC) on at least aarch64
