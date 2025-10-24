From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos-rebuild-ng: implement withShellFiles directly
Date: Fri, 24 Oct 2025 22:23:52 +0000
Message-ID: <455383.patch.525891d2b839@nixpkgs.nixlore.dev>
In-Reply-To: <455383@nixpkgs.nixlore.dev>
References: <455383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455383/commits/525891d2b8392a611eb37536d0042dfdb6156b53
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-rebuild-ng/0001-replacements.patch  | 10 +++----
 .../nixos-rebuild-ng/0002-help-runs-man.patch | 30 +++++++++++++++++++
 pkgs/by-name/ni/nixos-rebuild-ng/python.nix   |  4 +--
 .../src/nixos_rebuild/__init__.py             | 12 +++-----
 .../src/nixos_rebuild/constants.py            |  1 -
 .../src/nixos_rebuild/help.py                 |  7 +++++
 6 files changed, 47 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/0002-help-runs-man.patch
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/help.py

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
index b832cc322d1f..445d7da51a9d 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0001-replacements.patch
@@ -5,24 +5,22 @@ Subject: [PATCH] nixos-rebuild-ng: patch out actual replacements
 
 Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src`
 ---
- nixos_rebuild/constants.py | 20 ++++++++++----------
+ nixos_rebuild/constants.py | 18 +++++++++---------
  pyproject.toml             |  6 +++---
- 2 files changed, 13 insertions(+), 13 deletions(-)
+ 2 files changed, 12 insertions(+), 12 deletions(-)
 
 diff --git a/nixos_rebuild/constants.py b/nixos_rebuild/constants.py
-index 16164bbcd60b..e4423988c98a 100644
+index 9b2c04d88354..6c472320900d 100644
 --- a/nixos_rebuild/constants.py
 +++ b/nixos_rebuild/constants.py
-@@ -2,15 +2,15 @@ from typing import Final
+@@ -2,14 +2,14 @@ from typing import Final
  
  # These are replaced in a patch for the actual derivation; what's below supports running the tool
  # out of the Nixpkgs repository directly.
 -EXECUTABLE: Final[str] = "nixos-rebuild-ng"
 -WITH_REEXEC: Final[bool] = True
--WITH_SHELL_FILES: Final[bool] = True
 +EXECUTABLE: Final[str] = "@executable@"
 +WITH_REEXEC: Final[bool] = @withReexec@
-+WITH_SHELL_FILES: Final[bool] = @withShellFiles@
  
  # These names are replaced with absolute paths to Nix in the store.
 -NIX: Final[str] = "nix"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/0002-help-runs-man.patch b/pkgs/by-name/ni/nixos-rebuild-ng/0002-help-runs-man.patch
new file mode 100644
index 000000000000..f697797c605d
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/0002-help-runs-man.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Philip Taron <philip.taron@gmail.com>
+Date: Thu, 23 Oct 2025 05:46:07 -0700
+Subject: [PATCH] nixos-rebuild-ng: patch out print_help to use the man page
+
+Produced with `git format-patch -1 --zero-commit --stdout --relative=pkgs/by-name/ni/nixos-rebuild-ng/src`
+---
+ nixos_rebuild/help.py | 7 +++++--
+ 1 file changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/nixos_rebuild/help.py b/nixos_rebuild/help.py
+index 7437550a37b8..dcb730e09ced 100644
+--- a/nixos_rebuild/help.py
++++ b/nixos_rebuild/help.py
+@@ -1,7 +1,10 @@
+ import argparse
++from subprocess import run
+ from typing import NoReturn
+ 
++from .constants import EXECUTABLE
++
+ 
+ def print_help(parser: argparse.ArgumentParser) -> NoReturn:
+-    parser.print_help()
+-    parser.exit()
++    r = run(["man", "8", EXECUTABLE], check=False)
++    parser.exit(r.returncode)
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
index 95f570b78465..70d37e4fd407 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/python.nix
@@ -49,7 +49,6 @@ buildPythonApplication {
     (replaceVars ./0001-replacements.patch {
       inherit executable version;
       withReexec = if withReexec then "True" else "False";
-      withShellFiles = if withShellFiles then "True" else "False";
 
       # Make sure that we use the Nix package we depend on, not the ambient Nix in the PATH.
       #
@@ -65,7 +64,8 @@ buildPythonApplication {
       nix-instantiate = lib.getExe' nix "nix-instantiate";
       nix-store = lib.getExe' nix "nix-store";
     })
-  ];
+  ]
+  ++ lib.optional withShellFiles ./0002-help-runs-man.patch;
 
   postInstall = lib.optionalString withShellFiles ''
     scdoc < ${./nixos-rebuild.8.scd} > ${executable}.8
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 6d7ad01baebd..33596b0b740f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -1,11 +1,12 @@
 import argparse
 import logging
 import sys
-from subprocess import CalledProcessError, run
+from subprocess import CalledProcessError
 from typing import Final, assert_never
 
 from . import nix, services
-from .constants import EXECUTABLE, WITH_REEXEC, WITH_SHELL_FILES
+from .constants import WITH_REEXEC
+from .help import print_help
 from .models import Action, BuildAttr, Flake, Profile
 from .process import Remote
 from .utils import LogFormatter
@@ -204,12 +205,7 @@ def parse_args(
     }
 
     if args.help or args.action is None:
-        if WITH_SHELL_FILES:
-            r = run(["man", "8", EXECUTABLE], check=False)
-            parser.exit(r.returncode)
-        else:
-            parser.print_help()
-            parser.exit()
+        print_help(parser)
 
     def parser_warn(msg: str) -> None:
         print(f"{parser.prog}: warning: {msg}", file=sys.stderr)
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
index 16164bbcd60b..9b2c04d88354 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/constants.py
@@ -4,7 +4,6 @@ from typing import Final
 # out of the Nixpkgs repository directly.
 EXECUTABLE: Final[str] = "nixos-rebuild-ng"
 WITH_REEXEC: Final[bool] = True
-WITH_SHELL_FILES: Final[bool] = True
 
 # These names are replaced with absolute paths to Nix in the store.
 NIX: Final[str] = "nix"
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/help.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/help.py
new file mode 100644
index 000000000000..7437550a37b8
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/help.py
@@ -0,0 +1,7 @@
+import argparse
+from typing import NoReturn
+
+
+def print_help(parser: argparse.ArgumentParser) -> NoReturn:
+    parser.print_help()
+    parser.exit()
