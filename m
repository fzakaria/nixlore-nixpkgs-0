From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: 2.5.1 -> 2.5.2
Date: Sat, 21 Nov 2026 15:40:02 +0000
Message-ID: <591362.patch.9a9e3bce55c0@nixpkgs.nixlore.dev>
In-Reply-To: <591362@nixpkgs.nixlore.dev>
References: <591362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591362/commits/9a9e3bce55c0636f14638011ff6c831a6d4654cc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/2.5.1...2.5.2

Changelog: https://github.com/python-poetry/poetry/blob/2.5.2/CHANGELOG.md
---
 pkgs/by-name/po/poetry/unwrapped.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index d3af0fa16beb..b5a95c8fb0ac 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   findpython,
   installShellFiles,
   build,
@@ -36,24 +35,16 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-LlE5u6dyiLGQeMREDtZcCGdDtNjqm8hwlTPfx6UeF8U=";
+    hash = "sha256-boHy+eZOqam44xwXNqMLMhP+Plzeaomb8SCvK78zI6k=";
   };
 
-  patches = [
-    # https://github.com/python-poetry/poetry/pull/11133
-    (fetchpatch {
-      url = "https://github.com/python-poetry/poetry/commit/38a86661d2ae58694c76d0bb4e628e1400d6dc6f.patch";
-      hash = "sha256-MkaA78F+vYU3V95BDhpQLpnG1gstrHVOupyN7rmygaU=";
-    })
-  ];
-
   build-system = [
     poetry-core
   ];
@@ -129,11 +120,6 @@ buildPythonPackage rec {
   disabledTests = [
     "test_env_system_packages_are_relative_to_lib"
     "test_application_command_not_found_messages"
-    # PermissionError: [Errno 13] Permission denied: '/build/pytest-of-nixbld/pytest-0/popen-gw3/test_find_poetry_managed_pytho1/.local/share/pypoetry/python/pypy@3.10.8/bin/python'
-    "test_list_poetry_managed"
-    "test_list_poetry_managed"
-    "test_find_all_with_poetry_managed"
-    "test_find_poetry_managed_pythons"
     # expects `sys.executable` to be able to import poetry
     "test_no_slow_imports_when_importing_the_cli_entrypoint"
     # Flaky
