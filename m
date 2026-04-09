From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.docling-ibm-models: 3.11.0 -> 3.13.0
Date: Thu, 09 Apr 2026 20:19:19 +0000
Message-ID: <508419.patch.9c0ebcb9345a@nixpkgs.nixlore.dev>
In-Reply-To: <508419@nixpkgs.nixlore.dev>
References: <508419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508419/commits/9c0ebcb9345ac6cf2d1a72dc573689cc1010d0e5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling-ibm-models/compare/v3.11.0...v3.13.0

Changelog: https://github.com/DS4SD/docling-ibm-models/blob/v3.13.0/CHANGELOG.md
---
 .../docling-ibm-models/default.nix            | 34 ++++++++++---------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index 78665be7beab..7a91de39c52b 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -28,22 +28,27 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "docling-ibm-models";
-  version = "3.11.0";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-ibm-models";
-    tag = "v${version}";
-    hash = "sha256-foRoxuTqwNqn2q/3pAXNoiUYrAKwzXVnAabNRietZ40=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T8sVXG9s7jlhoRNexPRmCaiHPtQUAhDa9Z0Ri9i0zcc=";
   };
 
   build-system = [
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "jsonlines"
+    "numpy"
+    "transformers"
+  ];
   dependencies = [
     accelerate
     docling-core
@@ -61,15 +66,7 @@ buildPythonPackage rec {
     transformers
   ];
 
-  pythonRelaxDeps = [
-    "jsonlines"
-    "numpy"
-    "transformers"
-  ];
-
-  pythonImportsCheck = [
-    "docling_ibm_models"
-  ];
+  pythonImportsCheck = [ "docling_ibm_models" ];
 
   nativeCheckInputs = [
     datasets
@@ -77,8 +74,13 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTestPaths = [
+    # Require network access
+    "tests/test_tableformer_v2.py"
+  ];
+
   disabledTests = [
-    # Requires network access
+    # Require network access
     "test_code_formula_predictor" # huggingface_hub.errors.LocalEntryNotFoundError
     "test_figure_classifier" # huggingface_hub.errors.LocalEntryNotFoundError
     "test_layoutpredictor"
@@ -87,10 +89,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/DS4SD/docling-ibm-models/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/DS4SD/docling-ibm-models/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Docling IBM models";
     homepage = "https://github.com/DS4SD/docling-ibm-models";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
