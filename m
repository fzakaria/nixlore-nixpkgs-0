From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.makefun: pin to setuptools_80
Date: Sun, 17 May 2026 21:11:35 +0000
Message-ID: <521373.patch.b4538c1c7c54@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/b4538c1c7c54dfdee811dd694a4b7d8e0a4223d2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and update pytest pin to 8.3.
---
 pkgs/development/python-modules/makefun/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/makefun/default.nix b/pkgs/development/python-modules/makefun/default.nix
index 2065105ac8b1..3f7c4872e4bc 100644
--- a/pkgs/development/python-modules/makefun/default.nix
+++ b/pkgs/development/python-modules/makefun/default.nix
@@ -4,11 +4,11 @@
   buildPythonPackage,
 
   # build-system
-  setuptools,
+  setuptools_80,
   setuptools-scm,
 
   # tests
-  pytest7CheckHook,
+  pytest8_3CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -27,11 +27,13 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    setuptools
+    setuptools_80
     setuptools-scm
   ];
 
-  nativeCheckInputs = [ pytest7CheckHook ];
+  nativeCheckInputs = [
+    pytest8_3CheckHook
+  ];
 
   pythonImportsCheck = [ "makefun" ];
 
