From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: 2.4.3 -> 2.5.1
Date: Fri, 16 Oct 2026 19:43:55 +0000
Message-ID: <574954.patch.0c70e8d5194a@nixpkgs.nixlore.dev>
In-Reply-To: <574954@nixpkgs.nixlore.dev>
References: <574954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574954/commits/0c70e8d5194afbd109cb79da05d24de752a38aea
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/2.4.3...2.5.1

Changelog: https://github.com/python-poetry/poetry/blob/2.5.1/CHANGELOG.md
---
 pkgs/by-name/po/poetry/package.nix   |  4 ++--
 pkgs/by-name/po/poetry/unwrapped.nix | 24 +++++++++++-------------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 516ebab8c428..567ec734b4d6 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -18,12 +18,12 @@ let
       # We keep the override around even when the versions match, as
       # it's likely to become relevant again after the next Poetry update.
       poetry-core = super.poetry-core.overridePythonAttrs (old: rec {
-        version = "2.4.0";
+        version = "2.5.0";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = "poetry-core";
           tag = version;
-          hash = "sha256-i9EucMsoX8Z0iyhNDVYaczv1CSY/KaZpMjn/FGzIJU4=";
+          hash = "sha256-KEjdHHiXphtVqkq08VCSwmpw3r5SaDgftw1wxcujJPc=";
         };
       });
     }
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index 178fe5a4efe2..1c055472dc53 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -36,24 +36,21 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.4.3";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-ZYOnjWmcmswyugay8RuO/adkKo8/P9Xj9ADmEt4IHCE=";
+    hash = "sha256-LlE5u6dyiLGQeMREDtZcCGdDtNjqm8hwlTPfx6UeF8U=";
   };
 
   patches = [
-    # since virtualenv update to 21.6.1 the poetry tests do not pass.
-    # This should be removed once the upstream PR is merged and released.
-    # See : https://github.com/python-poetry/poetry/pull/10994
+    # https://github.com/python-poetry/poetry/pull/11133
     (fetchpatch {
-      url = "https://github.com/python-poetry/poetry/commit/aedda8577cd6e7c2d2b983130933a640b1b6545a.patch";
-      hash = "sha256-n1etA9em5+kvCN4yiLwBensUb7n6asW+xrIEhA9fNaE=";
-      excludes = [ "poetry.lock" ];
+      url = "https://github.com/python-poetry/poetry/commit/38a86661d2ae58694c76d0bb4e628e1400d6dc6f.patch";
+      hash = "sha256-MkaA78F+vYU3V95BDhpQLpnG1gstrHVOupyN7rmygaU=";
     })
   ];
 
@@ -127,17 +124,15 @@ buildPythonPackage rec {
   '';
 
   disabledTests = [
-    "test_builder_should_execute_build_scripts"
     "test_env_system_packages_are_relative_to_lib"
-    "test_install_warning_corrupt_root"
-    "test_no_additional_output_in_verbose_mode"
-    "test_project_plugins_are_installed_in_project_folder"
     "test_application_command_not_found_messages"
     # PermissionError: [Errno 13] Permission denied: '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_find_poetry_managed_pytho1/.local/share/pypoetry/python/pypy@3.10.8/bin/python'
     "test_list_poetry_managed"
     "test_list_poetry_managed"
     "test_find_all_with_poetry_managed"
     "test_find_poetry_managed_pythons"
+    # expects `sys.executable` to be able to import poetry
+    "test_no_slow_imports_when_importing_the_cli_entrypoint"
     # Flaky
     "test_threading_property_types"
     "test_threading_single_thread_safe"
@@ -162,7 +157,10 @@ buildPythonPackage rec {
   # Unset ambient PYTHONPATH in the wrapper, so Poetry only ever runs with its own,
   # isolated set of dependencies. This works because the correct PYTHONPATH is set
   # in the Python script, which runs after the wrapper.
-  makeWrapperArgs = [ "--unset PYTHONPATH" ];
+  makeWrapperArgs = [
+    "--unset"
+    "PYTHONPATH"
+  ];
 
   meta = {
     changelog = "https://github.com/python-poetry/poetry/blob/${src.tag}/CHANGELOG.md";
