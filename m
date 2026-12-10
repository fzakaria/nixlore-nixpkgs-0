From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] ndcurves: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:35 +0000
Message-ID: <600304.patch.0c824b6e0263@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/0c824b6e02635391a0b9d78ea72dc9dff4ba3e57
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndcurves/package.nix | 46 +++++++++++++++-------------
 1 file changed, 24 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/nd/ndcurves/package.nix b/pkgs/by-name/nd/ndcurves/package.nix
index d4bb2d67e682..0a0b9abb6a81 100644
--- a/pkgs/by-name/nd/ndcurves/package.nix
+++ b/pkgs/by-name/nd/ndcurves/package.nix
@@ -1,14 +1,15 @@
 {
-  cmake,
-  doxygen,
+  lib,
   fetchFromGitHub,
+  stdenv,
+
+  cmake,
   jrl-cmakemodules,
-  lib,
   pinocchio,
-  pkg-config,
   python3Packages,
   pythonSupport ? false,
-  stdenv,
+
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,18 +25,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
 
   strictDeps = true;
 
   buildInputs = [ jrl-cmakemodules ];
-  nativeBuildInputs =
-    jrl-cmakemodules.docsNativeBuildInputs
-    ++ lib.optionals pythonSupport [
-      python3Packages.python
-      python3Packages.pythonImportsCheckHook
-    ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs
+  ++ lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.pythonImportsCheckHook
+  ];
   propagatedBuildInputs =
     lib.optionals pythonSupport [
       python3Packages.eigenpy
@@ -43,15 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional (!pythonSupport) pinocchio;
 
-  cmakeFlags =
-    jrl-cmakemodules.docsCmakeFlags
-    ++ [
-      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
-      (lib.cmakeBool "CURVES_WITH_PINOCCHIO_SUPPORT" true)
-    ]
-    ++ lib.optional stdenv.hostPlatform.isAarch64 (
-      lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'curves_tests|python-curves'"
-    );
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "CURVES_WITH_PINOCCHIO_SUPPORT" true)
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags
+  ++ lib.optional stdenv.hostPlatform.isAarch64 (
+    lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;'curves_tests|python-curves'"
+  );
 
   doCheck = true;
 
