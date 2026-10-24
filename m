From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.rdkit: 2025.03.6 -> 2026.09.1
Date: Sat, 24 Oct 2026 10:51:35 +0000
Message-ID: <578277.patch.066907c6b88d@nixpkgs.nixlore.dev>
In-Reply-To: <578277@nixpkgs.nixlore.dev>
References: <578277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578277/commits/066907c6b88d2fce1a8eada338e3bb49e1d44349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/rdkit/default.nix          | 52 +++++++------------
 1 file changed, 19 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index c25f042f63ac..b26aa13630b6 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchzip,
-  applyPatches,
   replaceVars,
   cmake,
   comic-neue,
@@ -30,24 +29,20 @@ let
     chemdraw = fetchFromGitHub {
       owner = "Glysade";
       repo = "chemdraw";
-      tag = "v1.0.10";
-      hash = "sha256-ee2Oxvo2d7Yb59lN0zkrbFqy/3rOvVLo6qdS+f23wVQ=";
+      tag = "v1.0.14";
+      hash = "sha256-u3MSQqXzA0rGBH7KF96LlxBgR5twerQwY3cM0Rhf530=";
     };
-    yaehmop = applyPatches {
-      src = fetchFromGitHub {
-        owner = "greglandrum";
-        repo = "yaehmop";
-        rev = "v2025.03.1";
-        hash = "sha256-rhR7Ev+9Fk/Ks7R2x2SjWu1L/48a4zHDHUBohx1Dw/M=";
-      };
-
-      # Compatibility with CMake < 3.5 has been removed from CMake.
-      postPatch = ''
-        substituteInPlace tightbind/CMakeLists.txt \
-          --replace-fail \
-            "cmake_minimum_required(VERSION 3.0)" \
-            "cmake_minimum_required(VERSION 3.5)"
-      '';
+    yaehmop = fetchFromGitHub {
+      owner = "greglandrum";
+      repo = "yaehmop";
+      tag = "v2025.03.2";
+      hash = "sha256-YwP0uj6QLwby30hVESAtu1rv5pLTFhi0+EXN5IqICq8=";
+    };
+    ringdecomposerlib = fetchFromGitHub {
+      owner = "rareylab";
+      repo = "RingDecomposerLib";
+      tag = "v1.1.3_rdkit";
+      hash = "sha256-kYO37mHFCffQgM7jt+Op7cy8gNWE9d84ILHNebnQv+c=";
     };
     freesasa = fetchFromGitHub {
       owner = "mittinatten";
@@ -77,7 +72,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "rdkit";
-  version = "2025.03.6";
+  version = "2026.09.1";
   pyproject = false;
   __structuredAttrs = true;
 
@@ -89,7 +84,7 @@ buildPythonPackage (finalAttrs: {
       owner = "rdkit";
       repo = "rdkit";
       tag = "Release_${versionTag}";
-      hash = "sha256-DqnwfT+lX7OnArIcFlCBrDl+QDmNpbPO9u7OGwu8fJo=";
+      hash = "sha256-OH9g0qiOBT5f5sLf6944VjMt6obBzRoB3nUfhZd+gTk=";
     };
 
   unpackPhase = ''
@@ -108,6 +103,10 @@ buildPythonPackage (finalAttrs: {
     mkdir External/YAeHMOP/yaehmop
     ln -s ${external.yaehmop}/* External/YAeHMOP/yaehmop
 
+    mkdir External/RingFamilies/RingDecomposerLib
+    cp -r ${external.ringdecomposerlib}/* External/RingFamilies/RingDecomposerLib
+    chmod -R +w External/RingFamilies/RingDecomposerLib
+
     mkdir External/FreeSASA/freesasa
     cp -r ${external.freesasa}/* External/FreeSASA/freesasa
     chmod +w External/FreeSASA/freesasa/src
@@ -129,18 +128,6 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  # Prevent linking to libpython which fails on darwin with:
-  # Undefined symbols for architecture arm64
-  # Reverts https://github.com/rdkit/rdkit/commit/470df8cd2fab78d64ef1dd254576097b651c3dd9
-  postPatch = ''
-    substituteInPlace \
-      CMakeLists.txt \
-      External/pubchem_shape/Wrap/CMakeLists.txt \
-      --replace-fail \
-        "find_package(Python3 COMPONENTS Interpreter Development.Module NumPy" \
-        "find_package(Python3 COMPONENTS Interpreter Development NumPy"
-  '';
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
@@ -178,7 +165,6 @@ buildPythonPackage (finalAttrs: {
     (lib.cmakeBool "RDK_INSTALL_STATIC_LIBS" false)
     (lib.cmakeBool "RDK_TEST_MULTITHREADED" true)
     (lib.cmakeBool "RDK_USE_FLEXBISON" false)
-    (lib.cmakeBool "RDK_USE_URF" false)
     (lib.cmakeFeature "AVALONTOOLS_DIR" "avalon")
     (lib.cmakeFeature "FREESASA_SRC_DIR" "freesasa")
     (lib.cmakeFeature "maeparser_DIR" "${maeparser}/lib/cmake")
