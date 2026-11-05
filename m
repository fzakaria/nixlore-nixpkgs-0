From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.30 -> 1.0.31
Date: Thu, 05 Nov 2026 00:18:48 +0000
Message-ID: <583392.patch.cbef3537100d@nixpkgs.nixlore.dev>
In-Reply-To: <583392@nixpkgs.nixlore.dev>
References: <583392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583392/commits/cbef3537100d282514c7cde87ea9f55c878e9602
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/v1.0.30...v1.0.31

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.31/README.md#whats-new
---
 .../python-modules/timm/default.nix           | 63 ++++++++++++++-----
 1 file changed, 48 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index 2d66bcb7e68b..9af703815c58 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   pdm-backend,
@@ -16,6 +15,7 @@
   torchvision,
 
   # tests
+  bash,
   expecttest,
   pytestCheckHook,
   pytest-timeout,
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timm";
-  version = "1.0.30";
+  version = "1.0.31";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,20 +31,28 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NUoyA0q67TU9U5O9sd51q7Q0rvRsHoOfwZ8epiFyKrw=";
+    hash = "sha256-dbBgwtD4uHxVULKtuWqiX3WQRjPg4gxGfths4tUXZLw=";
   };
 
-  # Fix torch 2.11.0 compatibility
-  # AttributeError: 'AdamWLegacy' object has no attribute '_cuda_graph_capture_health_check'
-  postPatch = ''
-    substituteInPlace \
-      timm/optim/adopt.py \
-      timm/optim/adamw.py \
-      timm/optim/nadamw.py \
-      --replace-fail \
-        "_cuda_graph_capture_health_check" \
-        "_accelerator_graph_capture_health_check"
-  '';
+  postPatch =
+    # Fix torch 2.11.0 compatibility
+    # AttributeError: 'AdamWLegacy' object has no attribute '_cuda_graph_capture_health_check'
+    ''
+      substituteInPlace \
+        timm/optim/adopt.py \
+        timm/optim/adamw.py \
+        timm/optim/nadamw.py \
+        --replace-fail \
+          "_cuda_graph_capture_health_check" \
+          "_accelerator_graph_capture_health_check"
+    ''
+    # /bin/bash does not exist in the sandbox (sweep.py is not installed, only used by tests)
+    + ''
+      substituteInPlace sweep.py tests/test_sweep.py \
+        --replace-fail \
+          "#!/bin/bash" \
+          "#!${lib.getExe bash}"
+    '';
 
   build-system = [ pdm-backend ];
 
@@ -68,6 +76,29 @@ buildPythonPackage (finalAttrs: {
     lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # assert nan < 71.5658950805664
       "test_optim_factory"
+
+      # /sys/devices/system/cpu/ does not exist in the sandbox:
+      # RuntimeError: Failed to initialize cpuinfo!
+      "test_adafactor_bv_default_eps_per_param"
+      "test_adapt_non_rgb_input_conv"
+      "test_asl_multilabel_low_precision_logits"
+      "test_build_rotary_pos_embed_matches_legacy"
+      "test_compiled_foreach_adam_optimizers"
+      "test_create_model_transfers_multispectral_checkpoint"
+      "test_dinov3_coords_rounding"
+      "test_distribution_balanced_loss_edge_cases"
+      "test_laprop_load_legacy_float_state"
+      "test_mixed_grid_storage"
+      "test_mrope_reference_precision_and_meta_init"
+      "test_optimizer_low_precision"
+      "test_poly_binary_cross_entropy"
+      "test_poly_cross_entropy"
+      "test_rope_aug_eval_initialization_and_caches"
+      "test_rope_aug_output_dtype"
+      "test_rotary_apply_output_dtype_and_rounding"
+      "test_rotary_freqs_stay_fp32_after_cast"
+      "test_two_way_loss"
+      "test_zlpr_loss"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # AssertionError: assert 98178776.0 < 115.88214111328125
@@ -84,10 +115,12 @@ buildPythonPackage (finalAttrs: {
     "timm.data"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "PyTorch image models, scripts, and pretrained weights";
     homepage = "https://huggingface.co/docs/timm/index";
-    changelog = "https://github.com/huggingface/pytorch-image-models/blob/${finalAttrs.src.tag}/README.md#whats-new";
+    changelog = "https://github.com/huggingface/pytorch-image-models/blob/${finalAttrs.src.rev}/README.md#whats-new";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
