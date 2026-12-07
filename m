From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.finetuning-scheduler: 2.14.1 -> 2.15.0
Date: Mon, 07 Dec 2026 23:53:18 +0000
Message-ID: <599016.patch.216ea2dc8f25@nixpkgs.nixlore.dev>
In-Reply-To: <599016@nixpkgs.nixlore.dev>
References: <599016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599016/commits/216ea2dc8f2561a784e14cf381cc2026e3dedc71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speediedan/finetuning-scheduler/compare/v2.14.1...v2.15.0

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.15.0/CHANGELOG.md
---
 .../finetuning-scheduler/default.nix          | 44 +++++++++++++++++--
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 418a32beb1a1..2bf08379abad 100644
--- a/pkgs/development/python-modules/finetuning-scheduler/default.nix
+++ b/pkgs/development/python-modules/finetuning-scheduler/default.nix
@@ -10,6 +10,7 @@
   # dependencies
   pytorch-lightning,
   torch,
+  venngram,
 
   # tests
   pytestCheckHook,
@@ -18,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "finetuning-scheduler";
-  version = "2.14.1";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "speediedan";
     repo = "finetuning-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUDYqruMHBmr8ZMIg9A/VnOjf6REyxVsMYX4EdO7WHo=";
+    hash = "sha256-6WIX9tj+AJ2ksznpo7hLHqwei0i/YnSsgu2P/koLwwg=";
   };
 
   build-system = [ setuptools ];
@@ -37,13 +38,46 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     pytorch-lightning
     torch
+    venngram
   ];
 
   # needed while lightning is installed as package `pytorch-lightning` rather than`lightning`:
   env.PACKAGE_NAME = "pytorch";
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  postPatch =
+    # The standalone conversion only rewrites imports, not hardcoded `lightning.pytorch` logger names
+    ''
+      substituteInPlace \
+        src/finetuning_scheduler/lightning/fts.py \
+        src/finetuning_scheduler/strategy_adapters/fsdp.py \
+        tests/conftest.py \
+        tests/test_core_characterization.py \
+        tests/test_core_dist_exceptions.py \
+        tests/test_phase_characterization.py \
+        --replace-fail '"lightning.pytorch' '"pytorch_lightning'
+    '';
+
+  preCheck =
+    # /usr/bin/env is not available in the sandbox
+    ''
+      patchShebangs scripts
+      substituteInPlace tests/test_gpu_lease_retry.py \
+        --replace-fail \
+          "#!/usr/bin/env bash" \
+          "#!${stdenv.shell}"
+    '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   enabledTestPaths = [ "tests" ];
+  disabledTestPaths = [
+    # ModuleNotFoundError: No module named 'gpu_epsilon' (upstream GPU CI tooling)
+    "tests/test_phase_evidence_config.py"
+    "tests/test_release_eligibility.py"
+    "tests/test_special_tests_config.py"
+  ];
   disabledTests = [
     # AssertionError: assert 'lightning @ git+' in 'lightning>=2.5.0,<2.5.6'
     "test_get_lightning_requirement"
@@ -56,6 +90,10 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
     # slightly exceeds numerical tolerance on aarch64-linux:
     "test_fts_frozen_bn_track_running_stats"
+
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_fsdp_fp16_computes_in_half_precision"
   ];
 
   pythonImportsCheck = [ "finetuning_scheduler" ];
