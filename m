From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipx: cleanup
Date: Sat, 01 Aug 2026 16:09:39 +0000
Message-ID: <548121.patch.5ea3a9a61c67@nixpkgs.nixlore.dev>
In-Reply-To: <548121@nixpkgs.nixlore.dev>
References: <548121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548121/commits/5ea3a9a61c6746baf49b09879302f9b36d754018
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pipx/default.nix           | 78 ++++++++++---------
 1 file changed, 42 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index 80be54bde84e..5b745ba3cecf 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -1,35 +1,45 @@
 {
   lib,
   stdenv,
-  argcomplete,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   docutils,
-  hatchling,
   hatch-vcs,
+  hatchling,
+
+  # nativeBuildInputs
   installShellFiles,
+
+  # dependencies
+  argcomplete,
   colorama,
   filelock,
   packaging,
   platformdirs,
-  tomli,
   userpath,
+
+  # optional-dependencies
   uv,
-  git,
-  writableTmpDirAsHomeHook,
-  pytestCheckHook,
+
+  # tests
+  gitMinimal,
   pypiserver,
   pytest-cov-stub,
   pytest-mock,
   pytest-subprocess,
   pytest-xdist,
+  pytestCheckHook,
   watchdog,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pipx";
   version = "1.16.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
@@ -55,10 +65,8 @@ buildPythonPackage (finalAttrs: {
     filelock
     packaging
     platformdirs
-    tomli
     userpath
-  ]
-  ++ finalAttrs.passthru.optional-dependencies.uv;
+  ];
 
   optional-dependencies = {
     uv = [
@@ -67,20 +75,20 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    installShellFiles
     argcomplete
+    installShellFiles
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    git
-    writableTmpDirAsHomeHook
+    gitMinimal
     pypiserver
     pytest-cov-stub
     pytest-mock
     pytest-subprocess
     pytest-xdist
+    pytestCheckHook
     watchdog
+    writableTmpDirAsHomeHook
   ];
 
   pytestFlags = [
@@ -90,46 +98,46 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # disable tests, which require internet connection
-    "install"
-    "inject"
-    "ensure_null_pythonpath"
-    "missing_interpreter"
     "cache"
+    "determination"
+    "ensure_null_pythonpath"
+    "execute"
+    "expose"
+    "health"
+    "inject"
+    "install"
     "internet"
+    "json"
+    "legacy_venv"
+    "manifest"
+    "missing_interpreter"
+    "outdated"
+    "reset"
     "run"
     "runpip"
-    "upgrade"
     "suffix"
-    "legacy_venv"
-    "determination"
-    "json"
     "test_auto_update_shared_libs"
     "test_cli"
     "test_cli_global"
+    "test_contract_success_envelope"
+    "test_download_standalone_python_sets_tar_filter"
+    "test_download_standalone_python_supports_early_python_310"
     "test_fetch_missing_python"
     "test_list_does_not_trigger_maintenance"
     "test_list_pinned_packages"
+    "test_list_selected_package"
     "test_list_short"
     "test_list_standalone_interpreter"
     "test_list_unused_standalone_interpreters"
     "test_list_used_standalone_interpreters"
     "test_pin"
+    "test_remove_stale_venv_resources_keeps_files_pipx_does_not_own"
+    "test_shared_libs_create_preserves_pip_args"
+    "test_shared_libs_excludes_setuptools"
     "test_skip_maintenance"
     "test_unpin"
     "test_unpin_warning"
-    "test_shared_libs_excludes_setuptools"
-    "execute"
-    "expose"
-    "health"
-    "manifest"
-    "outdated"
-    "reset"
-    "test_contract_success_envelope"
-    "test_download_standalone_python_sets_tar_filter"
-    "test_download_standalone_python_supports_early_python_310"
-    "test_list_selected_package"
-    "test_remove_stale_venv_resources_keeps_files_pipx_does_not_own"
-    "test_shared_libs_create_preserves_pip_args"
+    "upgrade"
   ];
 
   # Keep long Darwin sandbox paths from wrapping literal test output.
@@ -146,8 +154,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "pipx" ];
 
-  __structuredAttrs = true;
-
   meta = {
     description = "Install and run Python applications in isolated environments";
     mainProgram = "pipx";
