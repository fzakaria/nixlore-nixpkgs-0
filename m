From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.scikit-learn: 1.8.0 -> 1.9.0
Date: Thu, 27 Aug 2026 23:19:50 +0000
Message-ID: <557197.patch.de78a71d9c53@nixpkgs.nixlore.dev>
In-Reply-To: <557197@nixpkgs.nixlore.dev>
References: <557197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557197/commits/de78a71d9c53a21f6e8c3fa5290be10f10ab3d2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-learn/scikit-learn/compare/1.8.0...1.9.0
Changelog: https://github.com/scikit-learn/scikit-learn/releases/tag/1.9.0
---
 .../python-modules/scikit-learn/default.nix   | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index bf50ab0b7a63..1ce36ba3cd71 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -16,8 +16,9 @@
   llvmPackages,
   pytestCheckHook,
   pytest-xdist,
-  pillow,
   joblib,
+  narwhals,
+  pillow,
   threadpoolctl,
 }:
 
@@ -25,13 +26,13 @@ buildPythonPackage rec {
   __structuredAttrs = true;
 
   pname = "scikit-learn";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "scikit_learn";
     inherit version;
-    hash = "sha256-m8y7O0Dj3hA1H49QaOEF0PQIOxpl+ge2Y0+8QBpih/0=";
+    hash = "sha256-iDMmaYnTpREBeKn64weDZ1Rgck0OHvsTsUkB0sZgxVc=";
   };
 
   postPatch = ''
@@ -39,9 +40,9 @@ buildPythonPackage rec {
       "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
       "'${version}',"
     substituteInPlace pyproject.toml \
-      --replace-fail "meson-python>=0.17.1,<0.19.0" meson-python \
-      --replace-fail "numpy>=2,<2.4.0" numpy \
-      --replace-fail "scipy>=1.10.0,<1.17.0" scipy
+      --replace-fail "meson-python>=0.17.1,<0.20.0" meson-python \
+      --replace-fail "numpy>=2,<2.5.0" numpy \
+      --replace-fail "scipy>=1.10.0,<1.18.0" scipy
   '';
 
   buildInputs = [
@@ -64,16 +65,12 @@ buildPythonPackage rec {
 
   dependencies = [
     joblib
+    narwhals
     numpy
     scipy
     threadpoolctl
   ];
 
-  pythonRelaxDeps = [
-    "numpy"
-    "scipy"
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-xdist
