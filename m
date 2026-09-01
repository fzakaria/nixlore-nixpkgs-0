From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deeptools: cleanup
Date: Tue, 01 Sep 2026 11:25:01 +0000
Message-ID: <558762.patch.20d548c86c0e@nixpkgs.nixlore.dev>
In-Reply-To: <558762@nixpkgs.nixlore.dev>
References: <558762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558762/commits/20d548c86c0efe6165c95fd03ca19982c5b48a45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deeptools/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/deeptools/package.nix b/pkgs/by-name/de/deeptools/package.nix
index 89ce71db89bb..8f6d2e70001e 100644
--- a/pkgs/by-name/de/deeptools/package.nix
+++ b/pkgs/by-name/de/deeptools/package.nix
@@ -2,13 +2,17 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+
+  # tests
   addBinToPathHook,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "deeptools";
   version = "3.5.6";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deeptools";
@@ -22,20 +26,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with python3Packages; [
-    numpy
-    scipy
+    deeptoolsintervals
     matplotlib
-    pysam
+    numpy
     numpydoc
-    pybigwig
-    py2bit
     plotly
-    deeptoolsintervals
+    py2bit
+    pybigwig
+    pysam
+    scipy
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
+  nativeCheckInputs = [
     addBinToPathHook
+    python3Packages.pytestCheckHook
+    versionCheckHook
   ];
 
   disabledTestPaths = [
@@ -67,5 +72,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       mit
       bsd3
     ];
+    mainProgram = "deeptools";
   };
 })
