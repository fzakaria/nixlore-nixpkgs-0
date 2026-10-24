From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx-lm: 0.31.3 -> 0.32.2
Date: Sat, 24 Oct 2026 12:07:26 +0000
Message-ID: <578299.patch.c560c686f2cd@nixpkgs.nixlore.dev>
In-Reply-To: <578299@nixpkgs.nixlore.dev>
References: <578299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578299/commits/c560c686f2cd83c38b93b281003175a254bd9315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ml-explore/mlx-lm/compare/v0.31.3...v0.32.2

Changelog: https://github.com/ml-explore/mlx-lm/releases/tag/v0.32.2
---
 .../python-modules/mlx-lm/default.nix         | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index 842e5c8c6e48..873a9154ec2f 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -5,6 +5,7 @@
 
   # build-system
   setuptools,
+  setuptools-scm,
 
   # dependencies
   jinja2,
@@ -12,19 +13,22 @@
   numpy,
   protobuf,
   pyyaml,
+  sentencepiece,
   transformers,
 
+  # optional-dependencies
+  pillow,
+
   # tests
   aiohttp,
   lm-eval,
   pytestCheckHook,
-  sentencepiece,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "mlx-lm";
-  version = "0.31.3";
+  version = "0.32.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,32 +36,37 @@ buildPythonPackage (finalAttrs: {
     owner = "ml-explore";
     repo = "mlx-lm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DPOJfsIucG8mWt4ZKenymCJo/i9Jw+a+iuIygIIYkA8=";
+    hash = "sha256-xXFzkqA1++4vi5RT7TNyhSTfRzoJ+CS9l31BYZUWOPA=";
   };
 
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
-  pythonRelaxDeps = [
-    "transformers"
-  ];
   dependencies = [
     jinja2
     mlx
     numpy
     protobuf
     pyyaml
+    sentencepiece
     transformers
   ];
 
+  optional-dependencies = {
+    vision = [
+      pillow
+    ];
+  };
+
   nativeCheckInputs = [
     aiohttp
     lm-eval
     pytestCheckHook
-    sentencepiece
     writableTmpDirAsHomeHook
-  ];
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "mlx_lm" ];
 
@@ -74,6 +83,7 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: [metal_kernel] No GPU back-end.
     "tests/test_losses.py"
     "tests/test_models.py::TestModels::test_bitnet"
+    "tests/test_muse_spark.py::TestMuseSpark"
 
     # TypeError: 'NoneType' object is not callable
     "tests/test_models.py::TestModels::test_gated_delta"
