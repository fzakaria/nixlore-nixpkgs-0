From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.recline: drop upstreamed patch
Date: Thu, 25 Sep 2025 13:38:07 +0000
Message-ID: <446039.patch.f5e1fa98df1a@nixpkgs.nixlore.dev>
In-Reply-To: <446039@nixpkgs.nixlore.dev>
References: <446039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446039/commits/f5e1fa98df1ae83abcb49cc503436caf9357728f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recline/default.nix        |  9 -----
 .../python-modules/recline/devendor.patch     | 38 -------------------
 2 files changed, 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/recline/devendor.patch

diff --git a/pkgs/development/python-modules/recline/default.nix b/pkgs/development/python-modules/recline/default.nix
index 3b88fda29ef9..b4d0226588db 100644
--- a/pkgs/development/python-modules/recline/default.nix
+++ b/pkgs/development/python-modules/recline/default.nix
@@ -20,15 +20,6 @@ buildPythonPackage rec {
     sha256 = "sha256-WBMt5jDPCBmTgVdYDN662uU2HVjB1U3GYJwn0P56WsI=";
   };
 
-  patches = [
-    # based on https://github.com/NetApp/recline/pull/21
-    ./devendor.patch
-  ];
-
-  postPatch = ''
-    rm -r recline/vendor/argcomplete
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ argcomplete ];
diff --git a/pkgs/development/python-modules/recline/devendor.patch b/pkgs/development/python-modules/recline/devendor.patch
deleted file mode 100644
index de54e203d356..000000000000
--- a/pkgs/development/python-modules/recline/devendor.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-commit 6ea5c039671de2547249c36ca3e1fb51fc4a7e06
-Author: Sandro Jäckel <sandro.jaeckel@gmail.com>
-Date:   Thu Feb 6 18:33:28 2025 +0100
-
-    Devendor argcomplete
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 5ac5cab..6b60188 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -21,6 +21,7 @@ packages = [
- ]
- 
- [tool.poetry.dependencies]
-+argcomplete = "*"
- python = ">=3.9.0,<4"
- windows-curses = {version = "^2.3.3", markers = "sys_platform == 'win32'"}
- pyreadline3 = {version = "^3.4.1", markers = "sys_platform == 'win32'"}
-diff --git a/recline/repl/completer.py b/recline/repl/completer.py
-index ff35583..1a05ae3 100644
---- a/recline/repl/completer.py
-+++ b/recline/repl/completer.py
-@@ -5,6 +5,7 @@
- as argument names and values.
- """
- 
-+import argcomplete
- import argparse
- import re
- import readline
-@@ -12,7 +13,6 @@
- 
- import recline
- from recline.arg_types.recline_type import UniqueParam
--from recline.vendor import argcomplete
- 
- 
- def match_command_hook(substitution, matches, *_):
