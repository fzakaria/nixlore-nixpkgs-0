From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.pyramid: 2.0.2 -> 2.1
Date: Sun, 17 May 2026 21:11:41 +0000
Message-ID: <521373.patch.fe760b16bc9d@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/fe760b16bc9d76d483406d5070bf171216d03fbd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Pylons/pyramid/blob/2.1/CHANGES.rst
---
 .../python-modules/pyramid/default.nix        | 32 +++++++------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid/default.nix b/pkgs/development/python-modules/pyramid/default.nix
index 6b76dad2eb72..c04a3e45faee 100644
--- a/pkgs/development/python-modules/pyramid/default.nix
+++ b/pkgs/development/python-modules/pyramid/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch2,
+  fetchFromGitHub,
   webtest,
   zope-component,
   hupper,
@@ -10,7 +9,7 @@
   plaster,
   plaster-pastedeploy,
   repoze-lru,
-  setuptools,
+  setuptools_80,
   translationstring,
   venusian,
   webob,
@@ -19,25 +18,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyramid";
-  version = "2.0.2";
+  version = "2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NyE4pzjkIWU1zHbczm7d1aGqypUTDyNU+4NCZMBvGN4=";
+  src = fetchFromGitHub {
+    owner = "Pylons";
+    repo = "pyramid";
+    tag = finalAttrs.version;
+    hash = "sha256-N0zH0BpS9ImSTWeADBOBSgLYI062sdLxTzwBENAawFc=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "python-3.13-compat.patch";
-      url = "https://github.com/Pylons/pyramid/commit/1079613eb07e2a67454378e1fc28815dfd64bb82.patch";
-      hash = "sha256-/jxbA2q0kAeXDvIwhNkO8h4KbKtdquWXAH7/0lV8MXc=";
-    })
-  ];
-
-  build-system = [ setuptools ];
+  build-system = [ setuptools_80 ];
 
   dependencies = [
     hupper
@@ -45,7 +38,6 @@ buildPythonPackage rec {
     plaster
     plaster-pastedeploy
     repoze-lru
-    setuptools # for pkg_resources
     translationstring
     venusian
     webob
@@ -64,8 +56,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python web framework";
     homepage = "https://trypyramid.com/";
-    changelog = "https://github.com/Pylons/pyramid/blob/${version}/CHANGES.rst";
+    changelog = "https://github.com/Pylons/pyramid/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.bsd0;
     maintainers = [ ];
   };
-}
+})
