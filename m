From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ocrmypdf: 17.7.0 -> 17.7.1
Date: Mon, 29 Jun 2026 04:35:35 +0000
Message-ID: <536530.patch.766b413ef0ed@nixpkgs.nixlore.dev>
In-Reply-To: <536530@nixpkgs.nixlore.dev>
References: <536530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536530/commits/766b413ef0ed829a20e2623237f4f1a3fb70cfcf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.7.0...v17.7.1

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.7.1/docs/releasenotes/version17.md
---
 pkgs/development/python-modules/ocrmypdf/default.nix |  4 ++--
 .../python-modules/ocrmypdf/use-pillow-heif.patch    | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 98ba94f12e21..33cebeede2e8 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "ocrmypdf";
-  version = "17.7.0";
+  version = "17.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-3WBqXrt1u7Xl1JJAKUHC3C5arCfCEsrYglIOfMrUx9g=";
+    hash = "sha256-LHNaWpnx11EGKvmudicMFCQJzTQMB2+Rz5JgHJN7lFk=";
   };
 
   patches = [
diff --git a/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch b/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch
index 0137ea02453d..cbd4cd9b88e1 100644
--- a/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch
+++ b/pkgs/development/python-modules/ocrmypdf/use-pillow-heif.patch
@@ -1,22 +1,22 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index 2caa0e75..f6fcf60a 100644
+index 7be62275..0b70ad88 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -16,7 +16,7 @@ dependencies = [
+@@ -17,7 +17,7 @@ dependencies = [
    "img2pdf>=0.5",
    "packaging>=20",
-   "pdfminer.six>=20220319",
+   "pdfminer.six>=20260107",  # fixes parsing of tokens split across the read buffer/streams (gh #1361)
 -  "pi-heif",                # Heif image format - maintainers: if this is removed, it will NOT break
 +  "pillow-heif",                # Heif image format - maintainers: if this is removed, it will NOT break
    "pikepdf>=10",
    "Pillow>=10.0.1",
    "pluggy>=1",
 diff --git a/src/ocrmypdf/_pipeline.py b/src/ocrmypdf/_pipeline.py
-index 90524d58..0be5a0f8 100644
+index 161d77df..1ec03a12 100644
 --- a/src/ocrmypdf/_pipeline.py
 +++ b/src/ocrmypdf/_pipeline.py
-@@ -42,7 +42,7 @@ from ocrmypdf.pdfinfo import Colorspace, Encoding, PageInfo, PdfInfo
- from ocrmypdf.pluginspec import OrientationConfidence
+@@ -49,7 +49,7 @@ from ocrmypdf.pdfinfo import Colorspace, Encoding, FloatRect, Ink, PageInfo, Pdf
+ from ocrmypdf.pluginspec import GhostscriptRasterDevice, OrientationConfidence
  
  try:
 -    from pi_heif import register_heif_opener
