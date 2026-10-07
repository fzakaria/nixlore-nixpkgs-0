From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.astroquery: adjust filterwarnings
Date: Wed, 07 Oct 2026 05:59:40 +0000
Message-ID: <571191.patch.07a81392070d@nixpkgs.nixlore.dev>
In-Reply-To: <571191@nixpkgs.nixlore.dev>
References: <571191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571191/commits/07a81392070d2c98ed0103df5f9ad4e1de7ecec1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add pkg-resources-backport
---
 .../python-modules/astroquery/default.nix     | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 162984af6643..5c932951dc8e 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -10,6 +10,7 @@
   html5lib,
   matplotlib,
   pillow,
+  pkg-resources-backport,
   pytest,
   pytest-astropy,
   pytest-dependency,
@@ -34,8 +35,18 @@ buildPythonPackage rec {
     hash = "sha256-BcdRBPnJfuW17p31xUhjBmP7Lv98CnmOTCO4aU0xpMM=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "auto_use = True" "auto_use = False"
+    filterwarnings_old=$(printf 'filterwarnings =\n    error')
+    filterwarnings_new=$(printf 'filterwarnings =\n    error\n    ignore:astropy.samp.*deprecated:Warning')
+    substituteInPlace setup.cfg \
+      --replace-fail "$filterwarnings_old" "$filterwarnings_new"
+  '';
+
   build-system = [
     astropy-helpers
+    pkg-resources-backport
     setuptools
   ];
 
@@ -48,14 +59,7 @@ buildPythonPackage rec {
     pyvo
   ];
 
-  # Disable automatic update of the astropy-helper module
-  postPatch = ''
-    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
-  '';
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  checkInputs = [
+  nativeCheckInputs = [
     boto3
     matplotlib
     pillow
@@ -64,6 +68,7 @@ buildPythonPackage rec {
     pytest-dependency
     pytest-rerunfailures
     pytest-timeout
+    pytestCheckHook
     writableTmpDirAsHomeHook
   ];
 
@@ -72,6 +77,12 @@ buildPythonPackage rec {
     cd build/lib
   '';
 
+  pytestFlags = [
+    "--import-mode=importlib"
+    "-W"
+    "ignore::pytest.PytestRemovedIn10Warning"
+  ];
+
   pythonImportsCheck = [ "astroquery" ];
 
   meta = {
