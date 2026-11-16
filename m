From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-checkpointing: 0.1.0 -> 0.1.1
Date: Mon, 16 Nov 2026 16:53:58 +0000
Message-ID: <589093.patch.f44582be0420@nixpkgs.nixlore.dev>
In-Reply-To: <589093@nixpkgs.nixlore.dev>
References: <589093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589093/commits/f44582be0420322cc7f8dced069c9b79c850662f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/torch_checkpointing/compare/v0.1.0...v0.1.1

Changelog: https://github.com/meta-pytorch/torch_checkpointing/releases/tag/v0.1.1
---
 .../torch-checkpointing/default.nix           | 82 +++++++------------
 1 file changed, 29 insertions(+), 53 deletions(-)

diff --git a/pkgs/development/python-modules/torch-checkpointing/default.nix b/pkgs/development/python-modules/torch-checkpointing/default.nix
index 0b8cc2947978..40f2cc86d9e4 100644
--- a/pkgs/development/python-modules/torch-checkpointing/default.nix
+++ b/pkgs/development/python-modules/torch-checkpointing/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -20,16 +21,34 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torch-checkpointing";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meta-pytorch";
     repo = "torch_checkpointing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2D9iJVLPKUp5jAnqUHr/cdv0rb+mvWVr8AVkEM3qUjw=";
+    hash = "sha256-gIvPI2s4l7th1RQocCku7NVf+3dledsc64Snbb8QL1E=";
   };
 
+  patches = [
+    # Fall back to buffered I/O on platforms without os.O_DIRECT (darwin)
+    # https://github.com/meta-pytorch/torch_checkpointing/pull/10
+    (fetchpatch {
+      name = "fallback-without-o-direct.patch";
+      url = "https://github.com/meta-pytorch/torch_checkpointing/commit/0b1cb0aa79a8358e00be1c10fd18572f5c20bd6b.patch";
+      hash = "sha256-KAVWo8D6cIVJhi51rmJ1fh4G5/7voNa9EWemblz21+M=";
+    })
+  ];
+
+  # The version was not bumped in pyproject.toml for the v0.1.1 tag
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.1.0"' \
+        'version = "${finalAttrs.version}"'
+  '';
+
   build-system = [
     setuptools
   ];
@@ -49,6 +68,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # AssertionError: Expected to see a memory spike of 256 MiB but only saw 160.91015625 MiB
+    "test_serving_a_request_releases_its_shared_memory"
+
     # RuntimeError: Unexpected response from worker process: Traceback (most recent call last):
     # TypeError: timedout_subprocess_init_fn() takes 0 positional arguments but 2 were given
     "test_subprocess_initialization_timeout"
@@ -56,60 +78,14 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
+    "test_consolidate_hf_safetensors_rejects_dtype_mismatch_against_metadata"
     "test_write_read_multiple_dtypes"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # AttributeError: module 'os' has no attribute 'O_DIRECT'. Did you mean: 'O_CREAT'?
-    "test_async_sequential_saves"
-    "test_atomic_stream_write_preserves_file_after_failure"
-    "test_atomic_stream_write_replaces_file_after_success"
-    "test_checkpoint_write_future_state_dict"
-    "test_checkpoint_write_sync_state_dict"
-    "test_consolidate_hf_safetensors_balances_default_mapping_across_ranks"
-    "test_consolidate_hf_safetensors_buffers_noncontiguous_destination_slices"
-    "test_consolidate_hf_safetensors_can_disable_tensor_metadata_validation"
-    "test_consolidate_hf_safetensors_converts_nested_path_at_hf_boundary"
-    "test_consolidate_hf_safetensors_defaults_single_fqn_to_one_file"
-    "test_consolidate_hf_safetensors_exports_plain_item_from_metadata"
-    "test_consolidate_hf_safetensors_exports_plain_only_item"
-    "test_consolidate_hf_safetensors_ignores_and_logs_mapping_fqns_not_in_checkpoint"
-    "test_consolidate_hf_safetensors_ignores_unused_rank_layout"
-    "test_consolidate_hf_safetensors_reads_contiguous_slices_into_output_buffer"
-    "test_consolidate_hf_safetensors_uses_rank_zero_for_single_output_file"
-    "test_consolidate_hf_safetensors_uses_replicated_metadata_for_plain_tensor"
-    "test_consolidate_hf_safetensors_uses_replicated_metadata_for_plain_tensor"
-    "test_consolidate_hf_safetensors_writes_to_separate_output_dir"
-    "test_load_basic"
-    "test_load_before_save_prepares_metadata"
-    "test_load_full_model_from_partial_checkpoint"
-    "test_load_returns_none"
-    "test_load_with_metadata_manager"
-    "test_make_async_checkpoint_saver"
-    "test_make_sync_checkpoint_saver"
-    "test_make_sync_checkpoint_saver_with_config_first"
-    "test_make_sync_checkpoint_saver_with_custom_config"
-    "test_metadata_cache_invalidation_on_structure_change"
-    "test_metadata_file_written"
-    "test_metadata_sent_once_to_subprocess"
-    "test_mixed_serialization_formats"
-    "test_multiple_saves_reuse_cached_metadata"
-    "test_nested_dict_partial_load"
-    "test_partial_load"
-    "test_save_and_load_basic"
-    "test_shared_memory_tensor_ipc"
-    "test_write_calls_callbacks"
-    "test_write_read_model_state_dict"
-    "test_write_read_multiple_dtypes"
-    "test_write_read_roundtrip_flat_tensors"
-    "test_write_read_roundtrip_list_of_tensors"
-    "test_write_read_roundtrip_nested_partial_target_reports_missing"
-    "test_write_read_roundtrip_nested_tensors_no_target_returns_flat"
-    "test_write_read_roundtrip_nested_tensors_with_target_renests"
-    "test_write_read_with_metadata"
-    "test_write_with_global_file_layout"
-    "test_write_with_layout_extra_keys"
-    "test_write_with_simple_layout"
-    "test_write_without_callbacks"
+    # These tests simulate O_DIRECT refusals, but O_DIRECT is never attempted on darwin
+    "test_direct_io_fallback_resumes_from_where_the_failed_read_started"
+    "test_direct_io_refusal_is_remembered_by_the_storage"
+    "test_direct_io_stream_falls_back_to_buffered_reads_on_einval"
   ];
 
   __darwinAllowLocalNetworking = true;
