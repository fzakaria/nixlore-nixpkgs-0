From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyface: modernize
Date: Wed, 07 Jan 2026 11:08:24 +0000
Message-ID: <477702.patch.8138aa9c1325@nixpkgs.nixlore.dev>
In-Reply-To: <477702@nixpkgs.nixlore.dev>
References: <477702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477702/commits/8138aa9c13250d870795a1df22bf80768790b3cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyface/default.nix         | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pyface/default.nix b/pkgs/development/python-modules/pyface/default.nix
index a4960e2f07b5..cbf153701731 100644
--- a/pkgs/development/python-modules/pyface/default.nix
+++ b/pkgs/development/python-modules/pyface/default.nix
@@ -1,31 +1,26 @@
 {
   lib,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
-  importlib-metadata,
-  importlib-resources,
   setuptools,
   traits,
-  pythonOlder,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyface";
   version = "8.0.0";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-fhNhg0e3pkjtIM29T9GlFkj1AQKR815OD/G/cKcgy/g=";
+  src = fetchFromGitHub {
+    owner = "enthought";
+    repo = "pyface";
+    tag = finalAttrs.version;
+    hash = "sha256-i97cosaFc5GTv5GJgpx1xc81mir/IWljSrAORUapymM=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    importlib-metadata
-    importlib-resources
+  dependencies = [
     traits
   ];
 
@@ -36,8 +31,8 @@ buildPythonPackage rec {
   meta = {
     description = "Traits-capable windowing framework";
     homepage = "https://github.com/enthought/pyface";
-    changelog = "https://github.com/enthought/pyface/releases/tag/${version}";
+    changelog = "https://github.com/enthought/pyface/releases/tag/${finalAttrs.src.tag}";
     maintainers = [ ];
     license = lib.licenses.bsdOriginal;
   };
-}
+})
