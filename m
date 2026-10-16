From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wandb: 0.30.0 -> 0.31.0
Date: Fri, 16 Oct 2026 21:34:08 +0000
Message-ID: <574994.patch.1f9f38168ba1@nixpkgs.nixlore.dev>
In-Reply-To: <574994@nixpkgs.nixlore.dev>
References: <574994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574994/commits/1f9f38168ba1f98e196ef189fa0d0433ee8bddfe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wandb/wandb/compare/v0.30.0...v0.31.0

Changelog: https://github.com/wandb/wandb/blob/v0.31.0/CHANGELOG.md
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/wandb/default.nix          | 51 ++++++++++++-------
 1 file changed, 32 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 19285f1d70a5..84cfc4c3fedf 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -10,7 +10,7 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
 
-  ## wandb-xpu
+  ## wandb-symon
   rustPlatform,
 
   ## parquet-rust-wrapper
@@ -58,6 +58,7 @@
   matplotlib,
   moto,
   moviepy,
+  optuna,
   pandas,
   parameterized,
   pillow,
@@ -82,27 +83,24 @@
 }:
 
 let
-  version = "0.30.0";
+  version = "0.31.0";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-4ccIM8bXbz8IkZeMBdr5zqoG7IxwwW8lb/VKIOOJWeE=";
+    hash = "sha256-Hp0e+7Lmng7eCGz46QyrmQcAfifUjNgzuubzPT23Ns4=";
   };
 
-  wandb-xpu = rustPlatform.buildRustPackage {
-    pname = "wandb-xpu";
-    version = "0.7.1";
+  wandb-symon = rustPlatform.buildRustPackage {
+    pname = "wandb-symon";
+    version = "0.8.0";
     inherit src;
 
-    sourceRoot = "${src.name}/xpu";
+    sourceRoot = "${src.name}/symon";
 
-    cargoHash = "sha256-arb96ajbju/CeAglgvTjD5/omrEpigEORjXVAVSSV2Q=";
+    cargoHash = "sha256-ZMa3aGbp4AtFBmATEua+woRlI9l7nTxfrevPcoZ3s1Y=";
 
     checkFlags = [
-      # fails in sandbox
-      "--skip=gpu_amd::tests::test_gpu_amd_new"
-
       # tries to download libtpu wheel from PyPI
       "--skip=tpu_libtpu::tests::test_libtpu_sdk"
     ];
@@ -113,7 +111,7 @@ let
     doInstallCheck = true;
 
     meta = {
-      mainProgram = "wandb-xpu";
+      mainProgram = "wandb-symon";
     };
   };
 
@@ -152,12 +150,12 @@ let
     sourceRoot = "${src.name}/core";
 
     postPatch =
-      # hardcode the `wandb-xpu` binary path.
+      # hardcode the `wandb-symon` binary path.
       ''
-        substituteInPlace internal/monitor/xpuresourcemanager.go \
+        substituteInPlace internal/monitor/symonresourcemanager.go \
           --replace-fail \
-            'cmdPath, err := getXPUCmdPath()' \
-            'cmdPath, err := "${lib.getExe wandb-xpu}", error(nil)'
+            'cmdPath, err := symonPath()' \
+            'cmdPath, err := "${lib.getExe wandb-symon}", error(nil)'
       ''
       # hardcode the `parquet-rust-wrapper` library path.
       + ''
@@ -229,7 +227,7 @@ buildPythonPackage (finalAttrs: {
     # Prevent the install script from trying to build and embed native binaries in the wheel.
     # Their paths have been patched accordingly in the `wandb-core` and `wandb` source codes.
     # https://github.com/wandb/wandb/blob/v0.18.5/hatch_build.py#L37-L47
-    WANDB_BUILD_SKIP_WANDB_XPU = true;
+    WANDB_BUILD_SKIP_WANDB_SYMON = true;
     WANDB_BUILD_SKIP_ORJSON = true;
     WANDB_BUILD_UNIVERSAL = true;
   };
@@ -238,6 +236,10 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRemoveDeps = [
+    # Only lazily imported for CES EvalTable logging, and not packaged in nixpkgs
+    "cwevals"
+  ];
   dependencies = [
     click
     opentelemetry-api
@@ -278,6 +280,7 @@ buildPythonPackage (finalAttrs: {
     matplotlib
     moto
     moviepy
+    optuna
     pandas
     parameterized
     pillow
@@ -320,6 +323,13 @@ buildPythonPackage (finalAttrs: {
 
     # Requires kfp which is not packaged
     "tests/unit_tests/test_kfp.py"
+
+    # UsageError: This W&B server does not support CES EvalTable logging.
+    "tests/unit_tests/test_eval_table_media_ces.py::test_eval_table_writes_supported_media_extensions_to_ces"
+    "tests/unit_tests/test_eval_table_media_ces.py::test_image_columns_register_distinct_overlay_class_labels"
+    "tests/unit_tests/test_eval_table_media_ces.py::test_image_overlay_class_labels_merge_with_resumed_string_ids"
+    "tests/unit_tests/test_eval_table_media_ces.py::test_image_overlay_keys_register_distinct_class_labels"
+    "tests/unit_tests/test_eval_table_media_ces.py::test_image_rows_merge_overlay_class_labels"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Breaks in sandbox: "Timed out waiting for wandb service to start"
@@ -412,6 +422,9 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: Not all requests have been executed
     "test_image_refs"
 
+    # AssertionError: logger state differs (pytest's own log capture handlers)
+    "test_restore_library_logs_undoes_routing"
+
     # cursed regression in click 8.4 leads to ansi escapes not being stripped
     # in output. since this output is asserted on in tests, we get failures to
     # match strings.
@@ -460,7 +473,7 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     inherit
       wandb-core
-      wandb-xpu
+      wandb-symon
       parquet-rust-wrapper
       ;
   };
@@ -472,6 +485,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ samuela ];
     mainProgram = "wandb";
-    broken = wandb-xpu.meta.broken || wandb-core.meta.broken;
+    broken = wandb-symon.meta.broken || wandb-core.meta.broken;
   };
 })
