From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.docling-ibm-models: 3.14.0 -> 4.0.4
Date: Tue, 27 Oct 2026 01:06:31 +0000
Message-ID: <579475.patch.a7eaf21d03a0@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475/commits/a7eaf21d03a0c617040668264c5f90f98132a695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../docling-ibm-models/default.nix            | 41 ++++---------------
 1 file changed, 9 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index c0f84865af0e..5a13bac3bf1a 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -4,33 +4,26 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  setuptools,
 
   # dependencies
-  accelerate,
-  docling-core,
   huggingface-hub,
-  jsonlines,
   numpy,
   opencv-python-headless,
   pillow,
-  pydantic,
-  rtree,
   safetensors,
   torch,
   torchvision,
-  tqdm,
   transformers,
 
   # tests
-  datasets,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-ibm-models";
-  version = "3.14.0";
+  version = "4.0.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,40 +31,32 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-ibm-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+nGqh/ABv6Zg/0iguqse4Sk6VPsUTDHNuOeQ7IkWdX0=";
+    hash = "sha256-ELMMnDGXPfq6S7EFwuHI2Zb9PnvcBrQcfAC8ek2VCJE=";
   };
 
+  # No [build-system] table upstream, so it falls back to setuptools
   build-system = [
-    poetry-core
+    setuptools
   ];
 
   pythonRelaxDeps = [
     "huggingface_hub"
-    "jsonlines"
-    "numpy"
-    "transformers"
   ];
   dependencies = [
-    accelerate
-    docling-core
     huggingface-hub
-    jsonlines
     numpy
+    # Declared as an optional extra upstream, but cv2 is imported unconditionally by tableformer
     opencv-python-headless
     pillow
-    pydantic
-    rtree
     safetensors
     torch
     torchvision
-    tqdm
     transformers
   ];
 
   pythonImportsCheck = [ "docling_ibm_models" ];
 
   nativeCheckInputs = [
-    datasets
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
@@ -79,21 +64,13 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Require network access
     "tests/test_tableformer_v2.py"
-  ];
-
-  disabledTests = [
-    # Require network access
-    "test_code_formula_predictor" # huggingface_hub.errors.LocalEntryNotFoundError
-    "test_figure_classifier" # huggingface_hub.errors.LocalEntryNotFoundError
-    "test_layoutpredictor"
-    "test_readingorder"
-    "test_tf_predictor"
+    "tests/test_tf_predictor.py"
   ];
 
   meta = {
-    changelog = "https://github.com/DS4SD/docling-ibm-models/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/docling-project/docling-ibm-models/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Docling IBM models";
-    homepage = "https://github.com/DS4SD/docling-ibm-models";
+    homepage = "https://github.com/docling-project/docling-ibm-models";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
