From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.pandas-datareader: 0.10.0 -> 0.11.1
Date: Wed, 07 Oct 2026 18:12:10 +0000
Message-ID: <571450.patch.91e9f17f20d1@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/91e9f17f20d12b5a47164eeb298d443331f431f2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pydata/pandas-datareader/releases/tag/v0.11.1
---
 .../pandas-datareader/default.nix             | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pandas-datareader/default.nix b/pkgs/development/python-modules/pandas-datareader/default.nix
index 33f8d11f4f21..fab285f6b8a8 100644
--- a/pkgs/development/python-modules/pandas-datareader/default.nix
+++ b/pkgs/development/python-modules/pandas-datareader/default.nix
@@ -1,27 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  pythonAtLeast,
   fetchPypi,
-  setuptools,
-  pandas,
   lxml,
+  pandas,
   requests,
+  setuptools-scm,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pandas-datareader";
   version = "0.11.1";
   pyproject = true;
 
-  disabled = pythonAtLeast "3.12";
-
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-4erbbSzKpLeodqHIG2/wMH+noItW93mYYqUCB8LmWgU=";
+    pname = "pandas_datareader";
+    inherit (finalAttrs) version;
+    hash = "sha256-4erbbSzKpLeodqHIG2/wMH+noItW93mYYqUCB8LmWgU=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools_scm>=8,<9" "setuptools_scm"
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     pandas
@@ -31,13 +38,15 @@ buildPythonPackage rec {
 
   # Tests are trying to load data over the network
   doCheck = false;
+
   pythonImportsCheck = [ "pandas_datareader" ];
 
   meta = {
     description = "Up to date remote data access for pandas, works for multiple versions of pandas";
     homepage = "https://github.com/pydata/pandas-datareader";
+    changelog = "https://github.com/pydata/pandas-datareader/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ evax ];
     platforms = lib.platforms.unix;
   };
-}
+})
