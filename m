From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepspeed: 0.19.6 -> 0.19.9
Date: Fri, 30 Oct 2026 11:14:06 +0000
Message-ID: <580931.patch.e48e13d34018@nixpkgs.nixlore.dev>
In-Reply-To: <580931@nixpkgs.nixlore.dev>
References: <580931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580931/commits/e48e13d34018c2efcd8ee4088a99a276cd65f3e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepspeedai/DeepSpeed/compare/v0.19.6...v0.19.9

Changelog: https://github.com/deepspeedai/DeepSpeed/releases/tag/v0.19.9
---
 .../python-modules/deepspeed/default.nix      | 32 ++++++++++++++++---
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index 7542f9b6c0f8..66341dc0f67e 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   symlinkJoin,
   cudaPackages,
   llvmPackages,
@@ -51,7 +52,7 @@ in
 
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "deepspeed";
-  version = "0.19.6";
+  version = "0.19.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -60,10 +61,19 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     repo = "DeepSpeed";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ospqxEo/UVt9eRolFZkNKnNnG02I+LWpEKXXJvjrH6Q=";
+    hash = "sha256-+MqZH6Xu7E3dScwbuoOPLxlsf65E/RZtj8aeraHYsrw=";
   };
 
-  patches = lib.optionals stdenv.cc.isClang [
+  patches = [
+    # py-cpuinfo reports no `flags` on Apple Silicon, so building CPU ops fails with `KeyError: 'flags'`
+    # https://github.com/deepspeedai/DeepSpeed/pull/8765
+    (fetchpatch {
+      name = "simd-width-no-flags.patch";
+      url = "https://github.com/deepspeedai/DeepSpeed/commit/9e511915fef514c44f80659a069be24a674a6e34.patch";
+      hash = "sha256-VRukAS4VD806ttN3ULU7Kq6AcFaceDjn/4Uq8Ot7LvI=";
+    })
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
     # The CPU op builders compile with `-fopenmp` but never link the OpenMP runtime.
     # GCC implies `-lgomp`, clang does not, so the JIT-built ops fail to `dlopen`:
     # "symbol not found in flat namespace '___kmpc_end_serialized_parallel'".
@@ -217,12 +227,26 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
+    "TestCheckpointConvertBuffers"
     "TestDistInferenceAllReduce"
-    "TestDistInferenceAllReduce"
+    "TestZeroStage0Hysteresis"
     "test_apply_rotary_pos_emb_grad_flow"
+    "test_fp16_hidden_gradient_blocks_that_cancel_stay_finite"
+    "test_fp16_loss_scale_does_not_overflow"
+    "test_fp16_product_cancelled_by_bias_stays_finite"
+    "test_gram_normalization_preserves_large_finite_gradient_direction"
+    "test_matches_hugging_face_loss_and_gradient"
     "test_on_device"
+    "test_output_dtype_preserves_nonfloating_buffers"
     "test_save_tensor_clone"
+    "test_selective_adamw_loads_counter_without_losing_precision"
+    "test_selective_adamw_resumed_counter_advances_past_old_limit"
+    "test_selective_adamw_step_counter_keeps_advancing"
     "test_subclass_param_init"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # PermissionError: [Errno 13] Permission denied: '/tmp/deepspeed_mvapich_hostfile'
+    "test_mvapich_runner"
   ];
 
   # Most tests spin up a distributed process group over loopback
