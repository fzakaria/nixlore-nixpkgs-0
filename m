From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.deepspeed: skip failing tests on aarch64-linux
Date: Sat, 29 Aug 2026 06:16:10 +0000
Message-ID: <557615.patch.c7496b9dfacb@nixpkgs.nixlore.dev>
In-Reply-To: <557615@nixpkgs.nixlore.dev>
References: <557615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557615/commits/c7496b9dfacb3b0ae6328c7be687d729490183db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepspeed/default.nix        | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index e707d86c3090..99d70a7edf88 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   symlinkJoin,
@@ -160,6 +161,12 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   disabledTestPaths = [
     # Require unpackaged `mup`
     "tests/unit/runtime/test_mup_optimizers.py"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # KeyError: 'vendor_id_raw'
+    "tests/unit/ops/adam/test_cpu_adam.py"
+    "tests/unit/ops/adam/test_hybrid_adam.py"
+    "tests/unit/ops/lion/test_cpu_lion.py"
   ];
 
   disabledTests = [
@@ -185,6 +192,16 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
     # Too long
     "TestWarmupCosineLR"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "TestDistInferenceAllReduce"
+    "TestDistInferenceAllReduce"
+    "test_apply_rotary_pos_emb_grad_flow"
+    "test_on_device"
+    "test_save_tensor_clone"
+    "test_subclass_param_init"
   ];
 
   # Some python tests are skipped unless a GPU is visible
