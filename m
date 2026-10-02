From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ocrmypdf: 17.11.0 -> 17.13.0
Date: Fri, 02 Oct 2026 17:40:26 +0000
Message-ID: <569525.patch.f46116cba423@nixpkgs.nixlore.dev>
In-Reply-To: <569525@nixpkgs.nixlore.dev>
References: <569525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569525/commits/f46116cba423e81839381c04fc82e567787e6d6f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.11.0...v17.13.0

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.13.0/docs/releasenotes/version17.md
---
 .../python-modules/ocrmypdf/default.nix       | 33 +++++++++++++++----
 .../ocrmypdf/use-pillow-heif.patch            | 26 ---------------
 2 files changed, 26 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 63b11b8ce6f9..6006b8866f05 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  deprecation,
+  cyclopts,
   fetchFromGitHub,
   fpdf2,
   ghostscript_headless,
@@ -21,18 +21,22 @@
   pypdfium2,
   pytest-xdist,
   pytestCheckHook,
+  python-dotenv,
   rich,
   reportlab,
   replaceVars,
+  streamlit,
   tesseract,
   uharfbuzz,
   unpaper,
+  watchfiles,
+  xpdf,
   installShellFiles,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ocrmypdf";
-  version = "17.11.0";
+  version = "17.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -45,11 +49,10 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-aQshgDyJ/nsk56C4SVYU/se9aK4WFgvFydiQFtDbAfM=";
+    hash = "sha256-4gjA33EEY9v+dmXh2yMthnE9x8lJ+wU1ZVBN5fnoqdA=";
   };
 
   patches = [
-    ./use-pillow-heif.patch
     (replaceVars ./paths.patch {
       gs = lib.getExe ghostscript_headless;
       jbig2 = lib.getExe jbig2enc;
@@ -67,12 +70,10 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   dependencies = [
-    deprecation
     fpdf2
     img2pdf
     packaging
     pdfminer-six
-    pillow-heif
     pikepdf
     pillow
     pluggy
@@ -80,13 +81,31 @@ buildPythonPackage (finalAttrs: {
     pypdfium2
     rich
     uharfbuzz
-  ];
+  ]
+  ++ pikepdf.optional-dependencies.pdfa;
+
+  optional-dependencies = {
+    heic = [ pillow-heif ];
+    watcher = [
+      cyclopts
+      python-dotenv
+      watchfiles
+    ];
+    webservice = [ streamlit ];
+  };
 
   nativeCheckInputs = [
     hypothesis
     pytest-xdist
     pytestCheckHook
     reportlab
+    xpdf # for pdftotext
+  ];
+
+  disabledTests = [
+    # tests set TZ=America/Los_Angeles but that doesn't seem to have an effect
+    "test_unzoned_creation_date_assumes_local_zone"
+    "test_assume_local_time_zone"
   ];
 
   pythonImportsCheck = [ "ocrmypdf" ];
diff --git a/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch b/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch
deleted file mode 100644
index cbd4cd9b88e1..000000000000
--- a/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 7be62275..0b70ad88 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -17,7 +17,7 @@ dependencies = [
-   "img2pdf>=0.5",
-   "packaging>=20",
-   "pdfminer.six>=20260107",  # fixes parsing of tokens split across the read buffer/streams (gh #1361)
--  "pi-heif",                # Heif image format - maintainers: if this is removed, it will NOT break
-+  "pillow-heif",                # Heif image format - maintainers: if this is removed, it will NOT break
-   "pikepdf>=10",
-   "Pillow>=10.0.1",
-   "pluggy>=1",
-diff --git a/src/ocrmypdf/_pipeline.py b/src/ocrmypdf/_pipeline.py
-index 161d77df..1ec03a12 100644
---- a/src/ocrmypdf/_pipeline.py
-+++ b/src/ocrmypdf/_pipeline.py
-@@ -49,7 +49,7 @@ from ocrmypdf.pdfinfo import Colorspace, Encoding, FloatRect, Ink, PageInfo, Pdf
- from ocrmypdf.pluginspec import GhostscriptRasterDevice, OrientationConfidence
- 
- try:
--    from pi_heif import register_heif_opener
-+    from pillow_heif import register_heif_opener
- except ImportError:
- 
-     def register_heif_opener():
