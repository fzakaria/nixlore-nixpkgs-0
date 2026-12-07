From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.finetuning-scheduler: 2.14.1 -> 2.15.0
Date: Mon, 07 Dec 2026 23:53:18 +0000
Message-ID: <599016.patch.78208d09847c@nixpkgs.nixlore.dev>
In-Reply-To: <599016@nixpkgs.nixlore.dev>
References: <599016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599016/commits/78208d09847cc343cdc80600962c96f2fe091643
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207235318.j7Qu_zEtLh3lrx9V49WUTfoxeLJhQU5YvJsKgply-JE@z>

Diff: https://github.com/speediedan/finetuning-scheduler/compare/v2.14.1...v2.15.0

Changelog: https://github.com/speediedan/finetuning-scheduler/blob/v2.15.0/CHANGELOG.md
---
 .../finetuning-scheduler/default.nix          | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
index 418a32beb1a1..80fac1fef07e 100644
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
@@ -37,13 +38,41 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     pytorch-lightning
     torch
+    venngram
   ];
 
   # needed while lightning is installed as package `pytorch-lightning` rather than`lightning`:
   env.PACKAGE_NAME = "pytorch";
 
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
+        --replace-fail "#!/usr/bin/env bash" "#!${stdenv.shell}"
+    '';
+
   nativeCheckInputs = [ pytestCheckHook ];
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
