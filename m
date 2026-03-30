From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.installer: 0.7.0 -> 1.0.0
Date: Mon, 30 Mar 2026 13:48:46 +0000
Message-ID: <505008.patch.8c93d1d15d94@nixpkgs.nixlore.dev>
In-Reply-To: <505008@nixpkgs.nixlore.dev>
References: <505008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505008/commits/8c93d1d15d9483432d90e690b61a6174332c6107
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/installer/blob/1.0.0/docs/changelog.md
---
 .../python-modules/installer/cross.patch      | 31 ++++-------
 .../python-modules/installer/default.nix      | 21 +++----
 .../installer/python313-compat.patch          | 55 -------------------
 3 files changed, 19 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/development/python-modules/installer/python313-compat.patch

diff --git a/pkgs/development/python-modules/installer/cross.patch b/pkgs/development/python-modules/installer/cross.patch
index 3e7f185f041d..a35e1763482d 100644
--- a/pkgs/development/python-modules/installer/cross.patch
+++ b/pkgs/development/python-modules/installer/cross.patch
@@ -1,5 +1,5 @@
 diff --git a/src/installer/__main__.py b/src/installer/__main__.py
-index 51014b9..45682d0 100644
+index b7a7445..6110e62 100644
 --- a/src/installer/__main__.py
 +++ b/src/installer/__main__.py
 @@ -30,6 +30,13 @@ def _get_main_parser() -> argparse.ArgumentParser:
@@ -16,27 +16,20 @@ index 51014b9..45682d0 100644
      parser.add_argument(
          "--compile-bytecode",
          action="append",
-@@ -86,7 +93,7 @@ def _main(cli_args: Sequence[str], program: Optional[str] = None) -> None:
-     with WheelFile.open(args.wheel) as source:
-         destination = SchemeDictionaryDestination(
-             scheme_dict=_get_scheme_dict(source.distribution, prefix=args.prefix),
--            interpreter=sys.executable,
-+            interpreter=args.executable,
-             script_kind=get_launcher_kind(),
-             bytecode_optimization_levels=bytecode_levels,
-             destdir=args.destdir,
-@@ -94,5 +101,6 @@ def _main(cli_args: Sequence[str], program: Optional[str] = None) -> None:
-         installer.install(source, destination, {})
- 
- 
-+
- if __name__ == "__main__":  # pragma: no cover
-     _main(sys.argv[1:], "python -m installer")
+@@ -102,7 +109,7 @@ def _main(cli_args: Sequence[str], program: str | None = None) -> None:
+                 source.validate_record(validate_contents=args.validate_record == "all")
+             destination = SchemeDictionaryDestination(
+                 scheme_dict=_get_scheme_dict(source.distribution, prefix=args.prefix),
+-                interpreter=sys.executable,
++                interpreter=args.executable,
+                 script_kind=get_launcher_kind(),
+                 bytecode_optimization_levels=bytecode_levels,
+                 destdir=args.destdir,
 diff --git a/tests/test_main.py b/tests/test_main.py
-index 391a13d..d7b4192 100644
+index cb09b3d..3200819 100644
 --- a/tests/test_main.py
 +++ b/tests/test_main.py
-@@ -53,6 +53,28 @@ def test_main_prefix(fancy_wheel, tmp_path):
+@@ -74,6 +74,28 @@ def test_main_prefix(fancy_wheel, tmp_path):
      }
  
  
diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
index b7273769abbb..b0fcdf21f463 100644
--- a/pkgs/development/python-modules/installer/default.nix
+++ b/pkgs/development/python-modules/installer/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchFromGitHub,
   pytestCheckHook,
   flit-core,
@@ -11,27 +10,21 @@
 
 buildPythonPackage rec {
   pname = "installer";
-  version = "0.7.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "installer";
     rev = version;
-    hash = "sha256-thHghU+1Alpay5r9Dc3v7ATRFfYKV8l9qR0nbGOOX/A=";
+    hash = "sha256-zOnDOaH+9h78Z1667n1Cr8HIm8+OPn2Vc1Zl4XksiCM=";
   };
 
-  patches =
-    lib.optionals (pythonAtLeast "3.13") [
-      # Fix compatibility with Python 3.13
-      # https://github.com/pypa/installer/pull/201
-      ./python313-compat.patch
-    ]
-    ++ [
-      # Add -m flag to installer to correctly support cross
-      # https://github.com/pypa/installer/pull/258
-      ./cross.patch
-    ];
+  patches = [
+    # Add -m flag to installer to correctly support cross
+    # https://github.com/pypa/installer/pull/258
+    ./cross.patch
+  ];
 
   nativeBuildInputs = [ flit-core ];
 
diff --git a/pkgs/development/python-modules/installer/python313-compat.patch b/pkgs/development/python-modules/installer/python313-compat.patch
deleted file mode 100644
index 423a550510eb..000000000000
--- a/pkgs/development/python-modules/installer/python313-compat.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From b23f89b10cf5d179bd6b0bad195ee36f43a5fb9e Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Edgar=20Ram=C3=ADrez=20Mondrag=C3=B3n?=
- <16805946+edgarrmondragon@users.noreply.github.com>
-Date: Tue, 19 Dec 2023 06:09:41 -0600
-Subject: [PATCH] Fix removed `importlib.resources.read_binary` in Python 3.13
- (#201)
-
-diff --git a/noxfile.py b/noxfile.py
-index a690c59..6a69cce 100644
---- a/noxfile.py
-+++ b/noxfile.py
-@@ -22,7 +22,7 @@ def lint(session):
-     session.run("pre-commit", "run", "--all-files", *args)
- 
- 
--@nox.session(python=["3.7", "3.8", "3.9", "3.10", "3.11", "pypy3"])
-+@nox.session(python=["3.7", "3.8", "3.9", "3.10", "3.11", "3.12", "3.13", "pypy3"])
- def test(session):
-     session.install(".")
-     session.install("-r", "tests/requirements.txt")
-@@ -42,7 +42,7 @@ def test(session):
-     )
- 
- 
--@nox.session(python=["3.7", "3.8", "3.9", "3.10", "3.11", "pypy3"])
-+@nox.session(python=["3.7", "3.8", "3.9", "3.10", "3.11", "3.12", "3.13", "pypy3"])
- def doctest(session):
-     session.install(".")
-     session.install("-r", "docs/requirements.txt")
-diff --git a/src/installer/scripts.py b/src/installer/scripts.py
-index d18060b..c9f96b4 100644
---- a/src/installer/scripts.py
-+++ b/src/installer/scripts.py
-@@ -3,9 +3,19 @@
- import io
- import os
- import shlex
-+import sys
- import zipfile
--from importlib.resources import read_binary
--from typing import TYPE_CHECKING, Mapping, Optional, Tuple
-+from types import ModuleType
-+from typing import TYPE_CHECKING, Mapping, Optional, Tuple, Union
-+
-+if sys.version_info >= (3, 9):  # pragma: no cover
-+    from importlib.resources import files
-+
-+    def read_binary(package: Union[str, ModuleType], file_path: str) -> bytes:
-+        return (files(package) / file_path).read_bytes()
-+
-+else:  # pragma: no cover
-+    from importlib.resources import read_binary
- 
- from installer import _scripts
- 
