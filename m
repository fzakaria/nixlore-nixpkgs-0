From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tld: 0.13.1 -> 0.13.2
Date: Tue, 17 Mar 2026 19:01:38 +0000
Message-ID: <500800.patch.fa000c5e5e4d@nixpkgs.nixlore.dev>
In-Reply-To: <500800@nixpkgs.nixlore.dev>
References: <500800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500800/commits/fa000c5e5e4d57b72ab902090194e9332a07a5e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/barseghyanartur/tld/blob/0.13.2/CHANGELOG.rst
---
 .../python-modules/tld/default.nix            | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/tld/default.nix b/pkgs/development/python-modules/tld/default.nix
index d1224750f409..0c68879d8d82 100644
--- a/pkgs/development/python-modules/tld/default.nix
+++ b/pkgs/development/python-modules/tld/default.nix
@@ -6,26 +6,30 @@
   fetchPypi,
   pytestCheckHook,
   pytest-cov-stub,
+  setuptools,
+  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "tld";
-  version = "0.13.1";
-  format = "setuptools";
+  version = "0.13.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dewAk2y89WT2c2HEFxM2NEC2xO8PDBWStbD75ywXo1A=";
+    hash = "sha256-2YP6krnXF0AHQvyoROKdXhgnEHnHvPq/ZtAbObShQ0U=";
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     factory-boy
     faker
+    pytest-cov-stub
+    pytestCheckHook
   ];
 
   doCheck = false; # missing pytest-codeblock
@@ -41,7 +45,6 @@ buildPythonPackage rec {
 
   meta = {
     description = "Extracts the top level domain (TLD) from the URL given";
-    mainProgram = "update-tld-names";
     homepage = "https://github.com/barseghyanartur/tld";
     changelog = "https://github.com/barseghyanartur/tld/blob/${version}/CHANGELOG.rst";
     # https://github.com/barseghyanartur/tld/blob/master/README.rst#license
@@ -52,5 +55,6 @@ buildPythonPackage rec {
       gpl2Only
     ];
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "update-tld-names";
   };
 }
