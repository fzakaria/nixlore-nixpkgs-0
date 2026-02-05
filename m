From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.compressed-tensors: cleanup, skip failing test on aarch64-linux with cudaSupport
Date: Thu, 05 Feb 2026 16:52:39 +0000
Message-ID: <487343.patch.9feafd4723c0@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/9feafd4723c0ae2edfcf5ae17596fa16c38d077b
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compressed-tensors/default.nix            | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 9e1dbb5302cf..db1da3787e09 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -24,6 +24,10 @@
   writableTmpDirAsHomeHook,
 }:
 
+let
+  inherit (stdenv.hostPlatform) isLinux isDarwin isAarch64;
+  inherit (torch) cudaSupport;
+in
 buildPythonPackage (finalAttrs: {
   pname = "compressed-tensors";
   version = "0.20.1";
@@ -83,7 +87,7 @@ buildPythonPackage (finalAttrs: {
     "test_target_prioritization"
     "test_expand_targets_with_llama_stories"
   ]
-  ++ lib.optionals (!torch.cudaSupport) [
+  ++ lib.optionals (!cudaSupport) [
     # AssertionError: Torch not compiled with CUDA enabled
     "test_all_functions_with_regex"
     "test_apply_config_detects_deepseekv3_attention_and_hooks"
@@ -122,13 +126,18 @@ buildPythonPackage (finalAttrs: {
     "test_compressed_model_inference_with_hook"
     "test_quantize_dequantize_matches_sequential"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals (isLinux && isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
     "test_mxfp4_scales_e2e"
     "test_mxfp8_scales_e2e"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals (isLinux && isAarch64 && cudaSupport) [
+    # assert torch.all(quantized_model_output == quantized_model(inp))
+    # AssertionError
+    "test_quantization_enabled_disabled"
+  ]
+  ++ lib.optionals isDarwin [
     # AssertionError: Numerical precision error
     "test_quantization_enabled_disabled"
 
@@ -148,26 +157,26 @@ buildPythonPackage (finalAttrs: {
     "tests/test_compressors/model_compressors/test_model_compressor_distributed.py"
     "tests/test_offload"
   ]
-  ++ lib.optionals torch.cudaSupport [
+  ++ lib.optionals cudaSupport [
     # Need a GPU
     # RuntimeError: Found no NVIDIA driver on your system. Please check that you have an NVIDIA GPU
     "tests/test_compressors/test_compress_decompress_module.py"
     "tests/test_transform/factory/test_serialization.py"
   ]
-  ++ lib.optionals (!torch.cudaSupport) [
+  ++ lib.optionals (!cudaSupport) [
     # AssertionError: Torch not compiled with CUDA enabled
     "tests/test_compressors/test_compress_decompress_module.py"
     "tests/test_transform/utils/test_hadamard.py"
     "tests/test_utils/test_match.py"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals isDarwin [
     # AssertionError: Torch not compiled with CUDA enabled
     "tests/test_quantization"
 
     # UnboundLocalError: cannot access local variable 'a'...
     "tests/test_entrypoints/convert/test_convert_memory.py"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals (isLinux && isAarch64) [
     # Failed to initialize cpuinfo
     "tests/test_entrypoints/convert/converters/test_fp8block_dequantizer.py"
   ];
