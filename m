From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.omegaconf: 2.3.0 -> 2.3.1
Date: Thu, 12 Nov 2026 05:35:47 +0000
Message-ID: <587032.patch.c242055ec4aa@nixpkgs.nixlore.dev>
In-Reply-To: <587032@nixpkgs.nixlore.dev>
References: <587032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587032/commits/c242055ec4aacfb103e99ec222289860da4e0bc8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hydra-ecosystem/omegaconf/compare/v2.3.0...v2.3.1

Changelog: https://github.com/hydra-ecosystem/omegaconf/blob/v2.3.1/NEWS.md
---
 ...support-for-dataclasses_missing_type.patch | 21 -------------------
 .../python-modules/omegaconf/default.nix      | 11 ++++------
 2 files changed, 4 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/omegaconf/0000-add-support-for-dataclasses_missing_type.patch

diff --git a/pkgs/development/python-modules/omegaconf/0000-add-support-for-dataclasses_missing_type.patch b/pkgs/development/python-modules/omegaconf/0000-add-support-for-dataclasses_missing_type.patch
deleted file mode 100644
index 6435d86a68a2..000000000000
--- a/pkgs/development/python-modules/omegaconf/0000-add-support-for-dataclasses_missing_type.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/omegaconf/omegaconf.py b/omegaconf/omegaconf.py
-index efde14a..a2a050e 100644
---- a/omegaconf/omegaconf.py
-+++ b/omegaconf/omegaconf.py
-@@ -7,6 +7,7 @@ import pathlib
- import sys
- import warnings
- from collections import defaultdict
-+from dataclasses import _MISSING_TYPE
- from contextlib import contextmanager
- from enum import Enum
- from textwrap import dedent
-@@ -828,6 +829,8 @@ class OmegaConf:
- 
-             if obj is _DEFAULT_MARKER_:
-                 obj = {}
-+            if isinstance(obj, _MISSING_TYPE):
-+                return OmegaConf.create({}, parent=parent, flags=flags)
-             if isinstance(obj, str):
-                 obj = yaml.load(obj, Loader=get_yaml_loader())
-                 if obj is None:
diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index f9b8dcf1cc5e..67d53e1a8f4f 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -5,7 +5,7 @@
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools_80,
+  setuptools,
   jre_minimal,
   pydevd,
   pytest-mock,
@@ -17,23 +17,20 @@
 
 buildPythonPackage rec {
   pname = "omegaconf";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hydra-ecosystem";
     repo = "omegaconf";
     tag = "v${version}";
-    hash = "sha256-Qxa4uIiX5TAyQ5rFkizdev60S4iVAJ08ES6FpNqf8zI=";
+    hash = "sha256-HvK6bNInPIkfdpNh8DifH7Wxt8m9uR+Y/qL3voIUw6w=";
   };
 
   patches = [
     (replaceVars ./antlr4.patch {
       antlr_jar = "${antlr4.out}/share/java/antlr-${antlr4.version}-complete.jar";
     })
-
-    # https://github.com/hydra-ecosystem/omegaconf/pull/1137
-    ./0000-add-support-for-dataclasses_missing_type.patch
   ];
 
   postPatch = ''
@@ -44,7 +41,7 @@ buildPythonPackage rec {
     sed -i 's/antlr4-python3-runtime==.*/antlr4-python3-runtime/' requirements/base.txt
   '';
 
-  build-system = [ setuptools_80 ];
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [ jre_minimal ];
 
