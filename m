From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sympy: build from GitHub sources, cleanup
Date: Wed, 20 May 2026 13:41:40 +0000
Message-ID: <522237.patch.4d80938179e0@nixpkgs.nixlore.dev>
In-Reply-To: <522237@nixpkgs.nixlore.dev>
References: <522237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522237/commits/4d80938179e0f3f158caa76d43a019a9b203b46c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sympy/default.nix          | 42 ++++++++++++++-----
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
index ef1e4183e307..0ec139e9514c 100644
--- a/pkgs/development/python-modules/sympy/default.nix
+++ b/pkgs/development/python-modules/sympy/default.nix
@@ -1,30 +1,48 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  glibcLocales,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   mpmath,
 
+  # tests
+  glibcLocales,
+
   # Reverse dependency
   sage,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "sympy";
   version = "1.14.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-09P+jfHloLQvDnvfUFQWl9vn0jdG6JSZDAMOKwXnJRc=";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sympy";
+    repo = "sympy";
+    tag = "sympy-${finalAttrs.version}";
+    hash = "sha256-aSMQ/H5agjsa+Lp7o15/irLSTLtmF/VEqMCBGbXbvmM=";
   };
 
-  nativeCheckInputs = [ glibcLocales ];
+  build-system = [
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ mpmath ];
+  pythonRelaxDeps = [
+    "mpmath"
+  ];
+  dependencies = [
+    mpmath
+  ];
 
   # tests take ~1h
   doCheck = false;
+  nativeCheckInputs = [ glibcLocales ];
   pythonImportsCheck = [ "sympy" ];
 
   passthru.tests = {
@@ -35,8 +53,10 @@ buildPythonPackage rec {
     description = "Python library for symbolic mathematics";
     mainProgram = "isympy";
     homepage = "https://www.sympy.org/";
+    downloadPage = "https://github.com/sympy/sympy";
+    changelog = "https://github.com/sympy/sympy/wiki/Release-Notes-for-${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     teams = [ lib.teams.sage ];
   };
-}
+})
