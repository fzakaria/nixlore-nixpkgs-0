From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworld: 0.3.5 -> 0.3.6 (fix build), modernize
Date: Sun, 13 Sep 2026 12:37:12 +0000
Message-ID: <562872.patch.b5b3975b5f51@nixpkgs.nixlore.dev>
In-Reply-To: <562872@nixpkgs.nixlore.dev>
References: <562872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562872/commits/b5b3975b5f51d0aa6cc93d4306b4d592eaf8ada0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/NixOS/nixpkgs/pull/542989, but the new version
already fixes the pkg_resources issue.

PyPi doesn't have the source files for 0.3.6, so switch to GitHub instead.
---
 .../python-modules/pyworld/default.nix        | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
index 7ac0bb756cd0..410fd4443b6e 100644
--- a/pkgs/development/python-modules/pyworld/default.nix
+++ b/pkgs/development/python-modules/pyworld/default.nix
@@ -1,31 +1,41 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   numpy,
   cython,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyworld";
-  version = "0.3.5";
-  format = "setuptools";
+  version = "0.3.6";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-G5PlPN22eg5PqjTWz5GaxsZi/rHIwO2QHXG1las5aqM=";
+  src = fetchFromGitHub {
+    owner = "JeremyCCHsu";
+    repo = "Python-Wrapper-for-World-Vocoder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FK/SNt6OOYWWv6fVX29J4WBvaQ4jjR45SI95igORrj0=";
+    fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   pythonImportsCheck = [ "pyworld" ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "PyWorld is a Python wrapper for WORLD vocoder";
     homepage = "https://github.com/JeremyCCHsu/Python-Wrapper-for-World-Vocoder";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.mic92 ];
   };
-}
+})
