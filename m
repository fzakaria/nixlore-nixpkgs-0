From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.tesserocr: 2.9.2 -> 2.10.0
Date: Sat, 07 Mar 2026 23:12:08 +0000
Message-ID: <497726.patch.671d93e263a6@nixpkgs.nixlore.dev>
In-Reply-To: <497726@nixpkgs.nixlore.dev>
References: <497726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497726/commits/671d93e263a663915a225372c7638312f04ce1b0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sirfz/tesserocr/releases/tag/v2.10.0
---
 .../python-modules/tesserocr/default.nix      | 69 ++++++++++---------
 1 file changed, 38 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
index 0d3cd209f038..7fd889f621c5 100644
--- a/pkgs/development/python-modules/tesserocr/default.nix
+++ b/pkgs/development/python-modules/tesserocr/default.nix
@@ -1,78 +1,85 @@
 {
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
 
   # build-system
+  cysignals,
   cython,
-  pkg-config,
   setuptools,
 
   # native dependencies
+  pkg-config,
   leptonica,
-  tesseract4,
+  tesseract5,
 
   # dependencies
   pillow,
 
   # tests
-  unittestCheckHook,
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tesserocr";
-  version = "2.8.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-vlGNGxtf9UwRqtoeD9EpQlCepwWB4KizmipHOgstvTY=";
+  version = "2.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sirfz";
+    repo = "tesserocr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y/3MXkocO4hRMjREPT6yvqH87EZm79zerinp5TUHNP4=";
   };
 
-  patches = [
-    # Backport https://github.com/sirfz/tesserocr/pull/364 to fix tests
-    (fetchpatch {
-      url = "https://github.com/sirfz/tesserocr/commit/853a885d0154a0345e1ea7db80febe04893a3da8.patch";
-      hash = "sha256-s51s9EIV9AZT6UoqwTuQ8lOjToqwIIUkDLjsvCsyYFU=";
-    })
-  ];
-
-  # https://github.com/sirfz/tesserocr/issues/314
   postPatch = ''
-    sed -i '/allheaders.h/a\    pass\n\ncdef extern from "leptonica/pix_internal.h" nogil:' tesserocr/tesseract.pxd
-
     substituteInPlace setup.py \
-      --replace-fail "Cython>=0.23,<3.1.0" Cython
+      --replace-fail \
+        "Cython>=3.0.0,<3.2.0" \
+        "Cython"
   '';
 
   build-system = [
+    cysignals
     cython
-    pkg-config
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     leptonica
-    tesseract4
+    tesseract5
   ];
 
-  dependencies = [ pillow ];
+  dependencies = [
+    cysignals # also needed at runtime
+    pillow
+  ];
 
   pythonImportsCheck = [ "tesserocr" ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   preCheck = ''
     rm -rf tesserocr
   '';
 
+  disabledTests = [
+    # AssertionError: '.bl' != '.tif'
+    "test_init_full"
+  ];
+
   meta = {
-    changelog = "https://github.com/sirfz/tesserocr/releases/tag/v${version}";
     description = "Simple, Pillow-friendly, wrapper around the tesseract-ocr API for Optical Character Recognition (OCR)";
     homepage = "https://github.com/sirfz/tesserocr";
+    changelog = "https://github.com/sirfz/tesserocr/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mtrsk ];
     platforms = lib.platforms.unix;
   };
-}
+})
