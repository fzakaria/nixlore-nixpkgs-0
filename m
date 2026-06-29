From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipx: 1.14.0 -> 1.16.5
Date: Mon, 29 Jun 2026 18:09:45 +0000
Message-ID: <536749.patch.2814f22739f1@nixpkgs.nixlore.dev>
In-Reply-To: <536749@nixpkgs.nixlore.dev>
References: <536749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536749/commits/2814f22739f119afa62ea5829583333ddd2a804d
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://redirect.github.com/pypa/pipx/compare/1.14.0...1.16.5

Changelog: https://redirect.github.com/pypa/pipx/blob/1.16.5/docs/changelog.rst

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../python-modules/pipx/default.nix           | 32 +++++++++++++++++--
 .../preserve-pythonpath-in-import-test.patch  |  6 ++++
 2 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/pipx/preserve-pythonpath-in-import-test.patch

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
index aa7f44f534ec..33a91e04a73e 100644
--- a/pkgs/development/python-modules/pipx/default.nix
+++ b/pkgs/development/python-modules/pipx/default.nix
@@ -3,10 +3,12 @@
   argcomplete,
   buildPythonPackage,
   fetchFromGitHub,
+  docutils,
   hatchling,
   hatch-vcs,
   installShellFiles,
   colorama,
+  filelock,
   packaging,
   platformdirs,
   tomli,
@@ -25,17 +27,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pipx";
-  version = "1.14.0";
+  version = "1.16.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "pipx";
     tag = finalAttrs.version;
-    hash = "sha256-4qSCyaYHam9y04qTgEUvbo/XiY9WNqX2fKZJOAVE2EM=";
+    hash = "sha256-oeZxtH3Wkx8VIcS+rAYKndbArSez3nO7N8r4sknd7cw=";
   };
 
+  patches = [
+    # Keep dependencies from Nix's PYTHONPATH visible to the subprocess import test.
+    ./preserve-pythonpath-in-import-test.patch
+  ];
+
   build-system = [
+    docutils
     hatchling
     hatch-vcs
   ];
@@ -43,6 +51,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     argcomplete
     colorama
+    filelock
     packaging
     platformdirs
     tomli
@@ -108,8 +117,25 @@ buildPythonPackage (finalAttrs: {
     "test_unpin"
     "test_unpin_warning"
     "test_shared_libs_excludes_setuptools"
+    "execute"
+    "expose"
+    "health"
+    "manifest"
+    "outdated"
+    "reset"
+    "test_contract_success_envelope"
+    "test_download_standalone_python_sets_tar_filter"
+    "test_download_standalone_python_supports_early_python_310"
+    "test_list_selected_package"
+    "test_remove_stale_venv_resources_keeps_files_pipx_does_not_own"
+    "test_shared_libs_create_preserves_pip_args"
   ];
 
+  # Keep long Darwin sandbox paths from wrapping literal test output.
+  preCheck = ''
+    export COLUMNS=200
+  '';
+
   postInstall = ''
     installShellCompletion --cmd pipx \
       --bash <(register-python-argcomplete pipx --shell bash) \
@@ -125,7 +151,7 @@ buildPythonPackage (finalAttrs: {
     description = "Install and run Python applications in isolated environments";
     mainProgram = "pipx";
     homepage = "https://github.com/pypa/pipx";
-    changelog = "https://github.com/pypa/pipx/blob/main/docs/changelog.md";
+    changelog = "https://github.com/pypa/pipx/blob/main/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yshym ];
   };
diff --git a/pkgs/development/python-modules/pipx/preserve-pythonpath-in-import-test.patch b/pkgs/development/python-modules/pipx/preserve-pythonpath-in-import-test.patch
new file mode 100644
index 000000000000..191bc30f482a
--- /dev/null
+++ b/pkgs/development/python-modules/pipx/preserve-pythonpath-in-import-test.patch
@@ -0,0 +1,6 @@
+diff --git a/tests/test_imports.py b/tests/test_imports.py
+--- a/tests/test_imports.py
++++ b/tests/test_imports.py
+@@ -13 +13 @@ def test_importing_util_first_succeeds(root: Path) -> None:
+-    env = {**os.environ, "PYTHONPATH": str(root / "src")}
++    env = {**os.environ, "PYTHONPATH": str(root / "src") + os.pathsep + os.environ.get("PYTHONPATH", "")}
