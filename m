From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.compressed-tensors: gate CUDA tests on torch.cudaSupport
Date: Wed, 02 Dec 2026 22:21:01 +0000
Message-ID: <596833.patch.0f94a756aea5@nixpkgs.nixlore.dev>
In-Reply-To: <596833@nixpkgs.nixlore.dev>
References: <596833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596833/commits/0f94a756aea5abf5d3579e4fc154c5cc8f37ed0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ccd745be5a65a355ee399602f6c08ba382554ad)
---
 .../compressed-tensors/default.nix            | 77 ++++++++-----------
 1 file changed, 33 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 9c9fe4294c27..5bac0c646b11 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -80,28 +80,8 @@ buildPythonPackage (finalAttrs: {
     "test_save_compressed_model"
     "test_target_prioritization"
     "test_expand_targets_with_llama_stories"
-
-    # AssertionError: Torch not compiled with CUDA enabled
-    "test_register_parameter"
-    "test_register_parameter_invalidates"
-    "test_set_item"
-    "test_set_item_buffers"
-    "test_update_offload_parameter_with_grad"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
-    # RuntimeError: Failed to initialize cpuinfo!
-    "test_mxfp4_scales_e2e"
-    "test_mxfp8_scales_e2e"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AssertionError: Numerical precision error
-    "test_quantization_enabled_disabled"
-
-    # torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/nix-25002-542173852/torchinductor__nixbld1/xo/cxovsevcfanmw7lgoddbnyhoxes3nzlu7ecugxedaq2zr4f6b2qh.main.so, 0x0002):
-    # symbol not found in flat namespace '___kmpc_barrier'
-    "test_compress_decompress_module"
-
+  ++ lib.optionals (!torch.cudaSupport) [
     # AssertionError: Torch not compiled with CUDA enabled
     "test_all_functions_with_regex"
     "test_apply_config_detects_deepseekv3_attention_and_hooks"
@@ -112,7 +92,6 @@ buildPythonPackage (finalAttrs: {
     "test_index_updated"
     "test_initialize_module_for_quantization_offloaded"
     "test_match_quantizable_tensors"
-    "test_match_quantizable_tensors"
     "test_memory_sharing"
     "test_missing_dest_files_raises"
     "test_mtp_tensors_saved_correctly"
@@ -126,11 +105,34 @@ buildPythonPackage (finalAttrs: {
     "test_pack_fp4_non_contiguous"
     "test_pack_fp4_to_uint8"
     "test_parameter_and_module_consistency"
+    "test_quantize_and_pack_fused"
+    "test_quantize_backends_match"
     "test_random_matrix_device_handling"
+    "test_register_parameter"
+    "test_register_parameter_invalidates"
+    "test_serialization"
+    "test_set_item"
+    "test_set_item_buffers"
     "test_single_shard_dest_creates_index"
+    "test_update_offload_parameter_with_grad"
+
     # Float8_e4m3fn errors
     "test_compressed_model_inference_with_hook"
     "test_quantize_dequantize_matches_sequential"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_mxfp4_scales_e2e"
+    "test_mxfp8_scales_e2e"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: Numerical precision error
+    "test_quantization_enabled_disabled"
+
+    # torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/nix-25002-542173852/torchinductor__nixbld1/xo/cxovsevcfanmw7lgoddbnyhoxes3nzlu7ecugxedaq2zr4f6b2qh.main.so, 0x0002):
+    # symbol not found in flat namespace '___kmpc_barrier'
+    "test_compress_decompress_module"
   ];
 
   disabledTestPaths = [
@@ -138,37 +140,24 @@ buildPythonPackage (finalAttrs: {
     "tests/test_quantization/lifecycle/test_apply.py"
     "tests/test_quantization/test_quant_config.py::test_map_to_checkpoint_names"
 
-    # RuntimeError: The weights trying to be saved contained shared tensors
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-random-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-random-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-True-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-True-random-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-False-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[False-False-random-hadamard]"
-
-    # AssertionError: Torch not compiled with CUDA enabled
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-True-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-True-random-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-False-hadamard]"
-    "tests/test_transform/factory/test_serialization.py::test_serialization[True-False-random-hadamard]"
-
     # AttributeError: 'NoneType' object has no attribute 'type'
     "tests/test_compressors/distributed/test_distributed_compression.py"
     "tests/test_compressors/distributed/test_module_parallel.py"
     "tests/test_compressors/model_compressors/test_model_compressor_distributed.py"
     "tests/test_offload"
-    # https://github.com/vllm-project/compressed-tensors/issues/885
-    "tests/test_compressors/model_compressors/test_model_compressor.py"
-
-    # Tests require CUDA
-    "tests/test_compressors/test_compress_decompress_module.py"
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals (!torch.cudaSupport) [
     # AssertionError: Torch not compiled with CUDA enabled
+    "tests/test_compressors/test_compress_decompress_module.py"
     "tests/test_transform/utils/test_hadamard.py"
     "tests/test_utils/test_match.py"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: Torch not compiled with CUDA enabled
+    "tests/test_quantization"
+
+    # UnboundLocalError: cannot access local variable 'a'...
+    "tests/test_entrypoints/convert/test_convert_memory.py"
   ];
 
   meta = {
