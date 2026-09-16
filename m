From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compressed-tensors: 0.17.1 -> 0.18.0
Date: Wed, 16 Sep 2026 23:28:09 +0000
Message-ID: <564049.patch.6d0c18ba1085@nixpkgs.nixlore.dev>
In-Reply-To: <564049@nixpkgs.nixlore.dev>
References: <564049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564049/commits/6d0c18ba10857b76d821e48b56e065d9dc01af1e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/compressed-tensors/default.nix     | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 2c143c869b5c..b16dc1460297 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "compressed-tensors";
-  version = "0.17.1";
+  version = "0.18.0";
   pyproject = true;
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "neuralmagic";
     repo = "compressed-tensors";
     tag = finalAttrs.version;
-    hash = "sha256-14AHbokDlN5iXy/fvOq7Xp1OS8N1b+Xpxd33KOylWiU=";
+    hash = "sha256-cbHP2YZgG0UY+rrcOKKwtgwga2pEZaEEMoJqq57pFb0=";
   };
 
   postPatch = ''
@@ -132,6 +132,8 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # these try to download models from HF Hub
     "tests/test_quantization/lifecycle/test_apply.py"
+    "tests/test_quantization/test_quant_config.py::test_map_to_checkpoint_names"
+
     # RuntimeError: The weights trying to be saved contained shared tensors
     "tests/test_transform/factory/test_serialization.py::test_serialization[True-hadamard]"
     "tests/test_transform/factory/test_serialization.py::test_serialization[True-random-hadamard]"
@@ -153,6 +155,11 @@ buildPythonPackage (finalAttrs: {
     "tests/test_compressors/distributed/test_module_parallel.py"
     "tests/test_compressors/model_compressors/test_model_compressor_distributed.py"
     "tests/test_offload"
+    # https://github.com/vllm-project/compressed-tensors/issues/885
+    "tests/test_compressors/model_compressors/test_model_compressor.py"
+
+    # Tests require CUDA
+    "tests/test_compressors/test_compress_decompress_module.py"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # AssertionError: Torch not compiled with CUDA enabled
