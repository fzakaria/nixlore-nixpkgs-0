From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.compressed-tensors: disable broken tests on Darwin
Date: Mon, 02 Nov 2026 19:22:39 +0000
Message-ID: <582364.patch.b946aae1e822@nixpkgs.nixlore.dev>
In-Reply-To: <582364@nixpkgs.nixlore.dev>
References: <582364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582364/commits/b946aae1e822a76e1bf818b3846923d787528c5f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compressed-tensors/default.nix            | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index b16dc1460297..9fa518a4a147 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -101,32 +101,34 @@ buildPythonPackage (finalAttrs: {
     "test_compress_decompress_module"
 
     # AssertionError: Torch not compiled with CUDA enabled
+    "test_all_functions_with_regex"
+    "test_apply_config_detects_deepseekv3_attention_and_hooks"
+    "test_attention_cache"
+    "test_complex_model_matching"
+    "test_correctness_model"
+    "test_custom_mtp_prefix"
+    "test_index_updated"
+    "test_initialize_module_for_quantization_offloaded"
     "test_match_quantizable_tensors"
-    "test_narrow_match_true_child_only"
-    "test_narrow_match_false_when_parent_also_matches"
+    "test_match_quantizable_tensors"
+    "test_memory_sharing"
+    "test_missing_dest_files_raises"
+    "test_mtp_tensors_saved_correctly"
     "test_narrow_match_false_when_neither_matches"
+    "test_narrow_match_false_when_parent_also_matches"
     "test_narrow_match_iterable_targets_any_true"
-    "test_narrow_match_with_explicit_module_argument"
     "test_narrow_match_top_level_behavior_documented"
-    "test_complex_model_matching"
-    "test_parameter_and_module_consistency"
-    "test_all_functions_with_regex"
-    "test_match_quantizable_tensors"
-    "test_mtp_tensors_saved_correctly"
-    "test_index_updated"
-    "test_single_shard_dest_creates_index"
+    "test_narrow_match_true_child_only"
+    "test_narrow_match_with_explicit_module_argument"
     "test_no_mtp_tensors_raises"
-    "test_missing_dest_files_raises"
-    "test_custom_mtp_prefix"
-    "test_apply_config_detects_deepseekv3_attention_and_hooks"
-    "test_initialize_module_for_quantization_offloaded"
-    "test_correctness_model"
+    "test_pack_fp4_to_uint8"
+    "test_parameter_and_module_consistency"
     "test_random_matrix_device_handling"
-    "test_memory_sharing"
-    "test_attention_cache"
+    "test_single_shard_dest_creates_index"
 
-    # TypeError: Trying to convert Float8_e4m3fn to the MPS backend but it does not have support for that dtype.
+    # Float8_e4m3fn errors
     "test_compressed_model_inference_with_hook"
+    "test_quantize_dequantize_matches_sequential"
   ];
 
   disabledTestPaths = [
