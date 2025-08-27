From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stix2-patterns: mark broken
Date: Wed, 27 Aug 2025 20:27:01 +0000
Message-ID: <437657.c3229645650@nixpkgs.nixlore.dev>
In-Reply-To: <437657@nixpkgs.nixlore.dev>
References: <437657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437657#issuecomment-3229645650
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I would fix mvt:
```diff
diff --git a/pkgs/by-name/mv/mvt/package.nix b/pkgs/by-name/mv/mvt/package.nix
index b81d8046b0e2..7cc584826425 100644
--- a/pkgs/by-name/mv/mvt/package.nix
+++ b/pkgs/by-name/mv/mvt/package.nix
@@ -1,10 +1,20 @@
 {
   lib,
   python3,
+  antlr4_9,
   fetchFromGitHub,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      antlr4-python3-runtime = super.antlr4-python3-runtime.override {
+        antlr4 = antlr4_9;
+      };
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "mvt";
   pyproject = true;
   version = "2.5.4";
@@ -16,9 +26,9 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-xDUjyvOsiweRqibTe7V8I/ABeaahCoR/d5w23qixp9A";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python.pkgs; [ setuptools ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python.pkgs; [
     adb-shell
     appdirs
     click
@@ -34,7 +44,7 @@ python3.pkgs.buildPythonApplication rec {
     tld
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python.pkgs; [
     pytestCheckHook
     pytest-mock
     stix2
```
But antlr4-python3-runtime 4.9.3 fails to build with
```
Traceback (most recent call last):
  File "/build/source/runtime/Python3/tests/run.py", line 6, in <module>
    from xpathtest import XPathTest
  File "/build/source/runtime/Python3/tests/xpathtest.py", line 5, in <module>
    from expr.ExprParser import ExprParser
  File "/build/source/runtime/Python3/tests/expr/ExprParser.py", line 5, in <module>
    from typing.IO import TextIO
ModuleNotFoundError: No module named 'typing.IO'; 'typing' is not a package
```
