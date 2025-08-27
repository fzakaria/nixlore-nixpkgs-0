From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/69] python312Packages.nipype: fix dependencies, minor refactor
Date: Wed, 27 Aug 2025 03:56:11 +0000
Message-ID: <437376.patch.12c327723174@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376/commits/12c3277231748ed805db724ec3f46d14eea303eb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `future` allows building with Python 3.13.
---
 .../python-modules/nipype/default.nix         | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index 80d0a894a9c8..8a656cf0c78d 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -9,8 +9,6 @@
   python-dateutil,
   etelemetry,
   filelock,
-  funcsigs,
-  future,
   looseversion,
   mock,
   networkx,
@@ -19,6 +17,7 @@
   packaging,
   prov,
   psutil,
+  puremagic,
   pybids,
   pydot,
   pytest,
@@ -42,7 +41,6 @@
 buildPythonPackage rec {
   pname = "nipype";
   version = "1.10.0";
-  disabled = pythonOlder "3.7";
   format = "setuptools";
 
   src = fetchPypi {
@@ -52,18 +50,16 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace nipype/interfaces/base/tests/test_core.py \
-      --replace "/usr/bin/env bash" "${bash}/bin/bash"
+      --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
   '';
 
   pythonRelaxDeps = [ "traits" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     click
     python-dateutil
     etelemetry
     filelock
-    funcsigs
-    future
     looseversion
     networkx
     nibabel
@@ -71,6 +67,7 @@ buildPythonPackage rec {
     packaging
     prov
     psutil
+    puremagic
     pydot
     rdflib
     scipy
@@ -97,11 +94,12 @@ buildPythonPackage rec {
   '';
   pythonImportsCheck = [ "nipype" ];
 
-  meta = with lib; {
-    homepage = "https://nipy.org/nipype/";
+  meta = {
+    homepage = "https://nipy.org/nipype";
     description = "Neuroimaging in Python: Pipelines and Interfaces";
+    changelog = "https://github.com/nipy/nipype/releases/tag/${version}";
     mainProgram = "nipypecli";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ashgillman ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ashgillman ];
   };
 }
