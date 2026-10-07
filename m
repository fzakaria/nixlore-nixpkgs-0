From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.typer: 0.25.1 -> 0.27.1 (#556212)
Date: Wed, 07 Oct 2026 18:12:08 +0000
Message-ID: <571450.patch.01ad36a0a13e@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/01ad36a0a13e3b9fbe0d25cbe65596f76bfb97c3
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastapi/typer/compare/0.25.1...0.27.1

Changelog: https://github.com/tiangolo/typer/releases/tag/0.27.1
---
 .../python-modules/typer/default.nix          | 37 +++++++------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 18af7de6c8ea..cc37b9885cfc 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -9,9 +9,6 @@
 
   # dependencies
   annotated-doc,
-  click,
-
-  # optional-dependencies
   rich,
   shellingham,
 
@@ -24,21 +21,29 @@
 
 buildPythonPackage rec {
   pname = "typer";
-  version = "0.25.1";
+  version = "0.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "typer";
     tag = version;
-    hash = "sha256-HIvXseuR7zUXFuTWzntDfHhAp8BcFjxo35gn0i4+03w=";
+    hash = "sha256-6I7MxBmSu8kX+eYO5fJSRJgN+UzfR1scIkm6pBfUb5k=";
   };
 
   postPatch = ''
     for f in $(find tests -type f -print); do
       # replace `sys.executable -m coverage run` with `sys.executable`
       sed -z -i 's/"-m",\n\?\s*"coverage",\n\?\s*"run",//g' "$f"
+      sed -i 's/-m coverage run//g' "$f"
     done
+    # These are already included in the PYTHONPATH.
+    # Overriding PYTHONPATH breaks the tests when executed by Nix
+    # ("No module named 'typer'" error) because it's used to find `typer` too.
+    substituteInPlace tests/test_tutorial/test_subcommands/test_tutorial001.py \
+      --replace-fail 'env["PYTHONPATH"] = ":".join(list(tutorial001_py310.__path__))' ""
+    substituteInPlace tests/test_tutorial/test_subcommands/test_tutorial003.py \
+      --replace-fail 'env["PYTHONPATH"] = ":".join(list(tutorial003_py310.__path__))' ""
   '';
 
   env.TIANGOLO_BUILD_PACKAGE = "typer";
@@ -47,7 +52,6 @@ buildPythonPackage rec {
 
   dependencies = [
     annotated-doc
-    click
     rich
     shellingham
   ];
@@ -61,23 +65,10 @@ buildPythonPackage rec {
     procps
   ];
 
-  disabledTestPaths = [
-    # Test CLI commands
-    "tests/test_tutorial/"
-  ];
-
-  disabledTests = [
-    "test_scripts"
-    # Likely related to https://github.com/sarugaku/shellingham/issues/35
-    # fails also on Linux
-    "test_show_completion"
-    "test_install_completion"
-    # AssertionError
-    "test_typo_suggestion_disabled"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    "test_install_completion"
-  ];
+  preCheck = ''
+    # Fix "No module named 'tests'" error in tests/test_types_file.py::test_binary_stderr
+    export PYTHONPATH="$PWD:$PYTHONPATH"
+  '';
 
   pythonImportsCheck = [ "typer" ];
 
