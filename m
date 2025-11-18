From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.zope-component: 6.0 -> 7.0
Date: Tue, 18 Nov 2025 01:10:00 +0000
Message-ID: <462746.patch.b3773d5bfe64@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746/commits/b3773d5bfe647b305b7e104c0c773884f6dd95ea
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.component/compare/6.0...7.0

Changelog: https://github.com/zopefoundation/zope.component/blob/7.0/CHANGES.rst
---
 .../python-modules/zope-component/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zope-component/default.nix b/pkgs/development/python-modules/zope-component/default.nix
index 81f90593b528..4db532448b8c 100644
--- a/pkgs/development/python-modules/zope-component/default.nix
+++ b/pkgs/development/python-modules/zope-component/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
   zope-event,
   zope-hookable,
@@ -17,15 +17,21 @@
 
 buildPythonPackage rec {
   pname = "zope-component";
-  version = "6.0";
+  version = "7.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "zope.component";
-    inherit version;
-    hash = "sha256-mgoEcq0gG5S0/mdBzprCwwuLsixRYHe/A2kt7E37aQY=";
+  src = fetchFromGitHub {
+    owner = "zopefoundation";
+    repo = "zope.component";
+    tag = version;
+    hash = "sha256-3Hl2sm2M0we+fpdt4GSjAStLSAJ1c4Za1vfm9Bj8z8s=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools ==" "setuptools >="
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -35,6 +41,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
+    hook = [ ];
     persistentregistry = [ persistent ];
     security = [
       zope-location
