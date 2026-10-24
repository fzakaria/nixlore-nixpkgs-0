From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vina: fix build
Date: Sat, 24 Oct 2026 10:06:49 +0000
Message-ID: <578249.patch.169d433aeaf0@nixpkgs.nixlore.dev>
In-Reply-To: <578249@nixpkgs.nixlore.dev>
References: <578249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578249/commits/169d433aeaf0d7689e3434b876195a8c27542b66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set pname to the actual Python distribution name (vina) so that pythonMetadataCheckPhase passes.
Also drop stale substitutions, use --replace-fail and stop inheriting meta.mainProgram.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../au/autodock-vina/python-bindings.nix      | 50 +++++++++++--------
 1 file changed, 28 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/au/autodock-vina/python-bindings.nix b/pkgs/by-name/au/autodock-vina/python-bindings.nix
index 53fc0a0d6b51..b8237ef33871 100644
--- a/pkgs/by-name/au/autodock-vina/python-bindings.nix
+++ b/pkgs/by-name/au/autodock-vina/python-bindings.nix
@@ -2,8 +2,14 @@
   lib,
   buildPythonPackage,
   autodock-vina,
-  swig,
+
+  # build-system
   setuptools,
+
+  # nativeBuildInputs
+  swig,
+
+  # dependencies
   numpy,
 }:
 
@@ -12,39 +18,35 @@ let
 in
 
 buildPythonPackage {
+  pname = "vina";
   inherit (autodock-vina)
-    pname
     version
     src
-    meta
     ;
-
   pyproject = true;
+  __structuredAttrs = true;
 
   sourceRoot = "${autodock-vina.src.name}/build/python";
 
-  postPatch = ''
-    # wildcards are not allowed
-    # https://github.com/ccsb-scripps/AutoDock-Vina/issues/176
-    substituteInPlace setup.py \
-      --replace "python_requires='>=3.5.*'" "python_requires='>=3.5'"
-
+  postPatch =
     # setupPyBuildFlags are not applied with `pyproject = true`
-    substituteInPlace setup.py \
-      --replace "= locate_boost()" "= '${lib.getDev boost}/include', '${boost}/lib'"
-
+    ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "= locate_boost()" \
+          "= '${lib.getDev boost}/include', '${lib.getLib boost}/lib'"
+    ''
     # this line attempts to delete the source code
-    substituteInPlace setup.py \
-      --replace "shutil.rmtree('src')" "..."
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail "shutil.rmtree('src')" "..."
+    '';
 
-    # np.int is deprecated
-    # https://github.com/ccsb-scripps/AutoDock-Vina/pull/167 and so on
-    substituteInPlace vina/vina.py \
-      --replace "np.int" "int"
-  '';
+  build-system = [
+    setuptools
+  ];
 
   nativeBuildInputs = [
-    setuptools
     swig
   ];
 
@@ -52,7 +54,7 @@ buildPythonPackage {
     boost
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
   ];
 
@@ -62,4 +64,8 @@ buildPythonPackage {
   pythonImportsCheck = [
     "vina"
   ];
+
+  meta = removeAttrs autodock-vina.meta [ "mainProgram" ] // {
+    description = "Python bindings for AutoDock Vina, an open-source molecular docking engine";
+  };
 }
