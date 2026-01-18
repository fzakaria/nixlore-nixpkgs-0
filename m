From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.sphinx-rtd-theme: relax sphinx constraint
Date: Sun, 18 Jan 2026 01:17:54 +0000
Message-ID: <481193.patch.51eaec69e6cb@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/51eaec69e6cbbd5c49953d31f07584c53277800d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modernize, clean up, prune unused deps.
---
 .../sphinx-rtd-theme/default.nix              | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index 791f0b691d98..64db324635a0 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -2,9 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   docutils,
   sphinx,
-  readthedocs-sphinx-ext,
   sphinxcontrib-jquery,
   pytestCheckHook,
 }:
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "sphinx-rtd-theme";
   version = "3.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "sphinx_rtd_theme";
@@ -20,20 +20,28 @@ buildPythonPackage rec {
     hash = "sha256-t0V7wl3acjsgsIamcLmVPIWeq2CioD7o6yuyPhduX4U=";
   };
 
+  build-system = [ setuptools ];
+
   preBuild = ''
     # Don't use NPM to fetch assets. Assets are included in sdist.
     export CI=1
   '';
 
-  propagatedBuildInputs = [
+  dependencies = [
     docutils
     sphinx
     sphinxcontrib-jquery
   ];
 
+  pythonRelaxDeps = [
+    "docutils"
+    "sphinxcontrib-jquery"
+    # https://github.com/readthedocs/sphinx_rtd_theme/pull/1666
+    "sphinx"
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
-    readthedocs-sphinx-ext
   ];
 
   disabledTests = [
@@ -41,11 +49,6 @@ buildPythonPackage rec {
     "test_basic"
   ];
 
-  pythonRelaxDeps = [
-    "docutils"
-    "sphinxcontrib-jquery"
-  ];
-
   pythonImportsCheck = [ "sphinx_rtd_theme" ];
 
   meta = {
