From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-subprocess: 1.5.3 -> 1.5.4
Date: Sun, 22 Mar 2026 18:20:46 +0000
Message-ID: <502266.patch.ab9b92fc8bf1@nixpkgs.nixlore.dev>
In-Reply-To: <502266@nixpkgs.nixlore.dev>
References: <502266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502266/commits/ab9b92fc8bf1e149506ce49e226fb44759606b4a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aklajnert/pytest-subprocess/compare/1.5.3...1.5.4

Changelog: https://github.com/aklajnert/pytest-subprocess/blob/1.5.4/HISTORY.rst
---
 .../pytest-subprocess/default.nix              | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-subprocess/default.nix b/pkgs/development/python-modules/pytest-subprocess/default.nix
index 72b67c58a3d2..b46373b85b9b 100644
--- a/pkgs/development/python-modules/pytest-subprocess/default.nix
+++ b/pkgs/development/python-modules/pytest-subprocess/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
   fetchpatch,
   setuptools,
   pytest,
@@ -17,23 +16,22 @@
 
 buildPythonPackage rec {
   pname = "pytest-subprocess";
-  version = "1.5.3";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aklajnert";
     repo = "pytest-subprocess";
     tag = version;
-    hash = "sha256-3vBYOk/P78NOjAbs3fT6py5QOOK3fX+AKtO4j5vxZfk=";
+    hash = "sha256-TFTY6enuyzQx0U+qHVde71VHqVa0oEGbSJUwhMAsI7Q=";
   };
 
-  patches = lib.optionals (pythonAtLeast "3.13") [
+  patches = [
+    # https://github.com/aklajnert/pytest-subprocess/pull/202
     (fetchpatch {
-      # python 3.14 compat
-      # the patch however breaks 3.12:
-      # https://github.com/aklajnert/pytest-subprocess/issues/192
-      url = "https://github.com/aklajnert/pytest-subprocess/commit/be30d9a94ba45afb600717e3fcd95b8b2ff2c60e.patch";
-      hash = "sha256-TYk/Zu2MF+ROEKTgZI1rzA2MlW2it++xElfGZS0Dn5s=";
+      name = "fix-test_any_matching_program.patch";
+      url = "https://github.com/aklajnert/pytest-subprocess/commit/14c571b9b72a7b7e429189a9455fc715e6f0dbce.patch";
+      hash = "sha256-xDj5KSyv+JXRuMoUKpIr5oDN9y8V14LApRXbzNi9HI8=";
     })
   ];
 
@@ -51,8 +49,6 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
-  pytestFlags = [ "-Wignore::DeprecationWarning" ];
-
   meta = {
     description = "Plugin to fake subprocess for pytest";
     homepage = "https://github.com/aklajnert/pytest-subprocess";
