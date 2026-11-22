From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dmt-core: fix dependencies and python 3.14 compatibility
Date: Sun, 22 Nov 2026 11:21:40 +0000
Message-ID: <591708.patch.58cf0bd43dee@nixpkgs.nixlore.dev>
In-Reply-To: <591708@nixpkgs.nixlore.dev>
References: <591708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591708/commits/58cf0bd43dee2940b7749b744edf92f7cf2cce25
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/dmt-core/default.nix       | 45 +++++++++++--------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
index bbbc9cdd1d86..04169ce0d668 100644
--- a/pkgs/development/python-modules/dmt-core/default.nix
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -1,11 +1,11 @@
 {
+  lib,
   buildPythonPackage,
   colormath,
   cycler,
-  fetchPypi,
+  fetchFromGitLab,
   h5py,
   joblib,
-  lib,
   more-itertools,
   numpy,
   pandas,
@@ -20,17 +20,19 @@
   semver,
   setuptools,
   verilogae,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dmt-core";
   version = "2.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "DMT_core";
-    hash = "sha256-489E+uNn4NgyCwxsUMEPH/1ZuM+5uNq4zx8F88rkHMU=";
+  src = fetchFromGitLab {
+    owner = "dmt-development";
+    repo = "dmt-core";
+    tag = "Version_${finalAttrs.version}";
+    hash = "sha256-w+xGp34oXvyii977u0b1j57BtYnbOrZ5QZ6U/0PBOfw=";
   };
 
   build-system = [
@@ -43,36 +45,41 @@ buildPythonPackage rec {
     h5py
     joblib
     more-itertools
+    numpy
     pandas
     pint
     pyarrow
     pytest
     pyyaml
+    reprint
     requests
     scikit-rf
     scipy
-    setuptools
-    numpy
     semver
-  ];
-
-  nativeBuildInputs = [
-    reprint
+    setuptools
     verilogae
   ];
 
-  preConfigure = ''
-    export HOME=$(mktemp -d)
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'version="9.9.9"' 'version="${finalAttrs.version}"'
+    substituteInPlace DMT/config/__init__.py \
+      --replace-fail 'pkgutil.get_loader("DMT.extraction")' 'None'
+    substituteInPlace DMT/core/__init__.py \
+      --replace-fail 'pkgutil.find_loader("DMT.extraction")' 'raise ImportError' \
+      --replace-fail 'pkgutil.find_loader("DMT.hl2")' 'raise ImportError'
   '';
 
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   pythonImportsCheck = [
     "DMT.core"
-    "reprint"
-    "verilogae"
   ];
 
   meta = {
-    changelog = "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
+    changelog = "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${finalAttrs.version}/CHANGELOG?ref_type=tags";
     description = "Tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure";
     homepage = "https://gitlab.com/dmt-development/dmt-core";
     license = lib.licenses.gpl3Plus;
@@ -82,4 +89,4 @@ buildPythonPackage rec {
     ];
     teams = with lib.teams; [ ngi ];
   };
-}
+})
