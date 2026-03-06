From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.compressed-tensors: 0.13.0 -> 0.14.0
Date: Fri, 06 Mar 2026 02:58:06 +0000
Message-ID: <497064.patch.ae4aae373825@nixpkgs.nixlore.dev>
In-Reply-To: <497064@nixpkgs.nixlore.dev>
References: <497064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497064/commits/ae4aae37382539871fc9304e77c7d3075855529e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compressed-tensors/default.nix            | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 5b827940bd6a..576616aea55b 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "compressed-tensors";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
@@ -33,12 +33,9 @@ buildPythonPackage (finalAttrs: {
     owner = "neuralmagic";
     repo = "compressed-tensors";
     tag = finalAttrs.version;
-    hash = "sha256-XsQRP186ISarMMES3P+ov4t/1KKJdl0tXBrfpjyM3XA=";
+    hash = "sha256-auiVCTL4WpfaD2cwdG3kt08+nW77T/txWZP4SAW00mk=";
   };
 
-  #  RuntimeError("torch.compile is not supported on Python 3.14+")
-  disabled = pythonAtLeast "3.14";
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools_scm==8.2.0" "setuptools_scm"
@@ -59,6 +56,8 @@ buildPythonPackage (finalAttrs: {
     transformers
   ];
 
+  pythonRelaxDeps = [ "transformers" ];
+
   doCheck = true;
 
   pythonImportsCheck = [ "compressed_tensors" ];
@@ -83,6 +82,13 @@ buildPythonPackage (finalAttrs: {
     "test_save_compressed_model"
     "test_target_prioritization"
     "test_expand_targets_with_llama_stories"
+
+    # AssertionError: Torch not compiled with CUDA enabled
+    "test_register_parameter"
+    "test_register_parameter_invalidates"
+    "test_set_item"
+    "test_set_item_buffers"
+    "test_update_offload_parameter_with_grad"
   ];
 
   disabledTestPaths = [
@@ -93,6 +99,16 @@ buildPythonPackage (finalAttrs: {
     "tests/test_transform/factory/test_serialization.py::test_serialization[True-random-hadamard]"
     "tests/test_transform/factory/test_serialization.py::test_serialization[False-hadamard]"
     "tests/test_transform/factory/test_serialization.py::test_serialization[False-random-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[False-True-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[False-True-random-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[False-False-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[False-False-random-hadamard]"
+
+    # AssertionError: Torch not compiled with CUDA enabled
+    "tests/test_transform/factory/test_serialization.py::test_serialization[True-True-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[True-True-random-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[True-False-hadamard]"
+    "tests/test_transform/factory/test_serialization.py::test_serialization[True-False-random-hadamard]"
   ];
 
   meta = {
