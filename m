From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ocrmypdf: 17.13.0 -> 17.14.2
Date: Wed, 11 Nov 2026 18:03:09 +0000
Message-ID: <586831.patch.c9380c3ff3fa@nixpkgs.nixlore.dev>
In-Reply-To: <586831@nixpkgs.nixlore.dev>
References: <586831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586831/commits/c9380c3ff3fa112ef41f22f25564ae737537978e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.13.0...v17.14.2

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.14.2/docs/releasenotes/version17.md
---
 pkgs/development/python-modules/ocrmypdf/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 9687d6ed49e6..13667c627803 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -10,6 +10,8 @@
   hypothesis,
   img2pdf,
   jbig2enc,
+  numpy,
+  onnxruntime,
   packaging,
   pdfminer-six,
   pillow-heif,
@@ -22,6 +24,7 @@
   pytest-xdist,
   pytestCheckHook,
   python-dotenv,
+  rapidocr,
   rich,
   reportlab,
   replaceVars,
@@ -36,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ocrmypdf";
-  version = "17.13.0";
+  version = "17.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -49,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-4gjA33EEY9v+dmXh2yMthnE9x8lJ+wU1ZVBN5fnoqdA=";
+    hash = "sha256-5HGkwF98L7TnFP2WjJfowD4BCttMnBhCEjXWInbQwjU=";
   };
 
   patches = [
@@ -86,6 +89,10 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     heic = [ pillow-heif ];
+    rapidocr = [
+      onnxruntime
+      rapidocr
+    ];
     watcher = [
       cyclopts
       python-dotenv
@@ -96,6 +103,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     hypothesis
+    numpy
     pytest-xdist
     pytestCheckHook
     reportlab
