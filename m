From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.sigima: 1.2.0 -> 1.4.1
Date: Wed, 11 Nov 2026 17:48:55 +0000
Message-ID: <586824.patch.cddb729d79df@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/cddb729d79df06f9a1a84e5894e0bdb068cf00dc
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/sigima/default.nix         | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index fe4ba9d15b9a..5d83c504c2c2 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   guidata,
+  imagecodecs,
   makefun,
   numpy,
   packaging,
@@ -15,12 +16,12 @@
   pywavelets,
   scikit-image,
   scipy,
-  typing-extensions,
 
   # optional-dependencies
   babel,
   build,
   coverage,
+  jsonschema,
   pre-commit,
   pylint,
   ruff,
@@ -45,7 +46,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigima";
-  version = "1.2.0";
+  version = "1.4.1";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -53,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DataLab-Platform";
     repo = "Sigima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pKI1xODYR0ZanXEI3r3UhKj2FvrBA8MWVwSpcg+GBls=";
+    hash = "sha256-hrkGBSWtKuLXVHi0RXyUWf66XkhLPgdOHaUTrNtBrVU=";
   };
 
   build-system = [
@@ -62,6 +63,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     guidata
+    imagecodecs
     makefun
     numpy
     packaging
@@ -69,7 +71,6 @@ buildPythonPackage (finalAttrs: {
     pywavelets
     scikit-image
     scipy
-    typing-extensions
   ];
 
   optional-dependencies = {
@@ -108,13 +109,15 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  disabledTests = [
+    # TODO re-enable this test when imagecodecs with cctitt support
+    # added in https://github.com/NixOS/nixpkgs/pull/582105 is available for nixpkgs master
+    "test_read_ccitt_group4_tiff"
   ];
 
-  pythonRelaxDeps = [
-    "numpy"
-    "scipy"
+  nativeCheckInputs = [
+    pytestCheckHook
+    jsonschema
   ];
 
   pythonImportsCheck = [
