From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] pinocchio: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:29 +0000
Message-ID: <600304.patch.b472d46bf9fb@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/b472d46bf9fba6e8d3ce167de43da7b8278522cb
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinocchio/package.nix         | 29 ++++++++++---------
 .../python-modules/pinocchio/default.nix      |  2 +-
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index b16327562362..67b07b9a9b8d 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -5,7 +5,11 @@
   nix-update-script,
   stdenv,
 
+  # nativeBuildInputs
+  cmake,
+
   # buildInputs
+  example-robot-data,
   jrl-cmakemodules,
 
   # propagatedBuildInputs
@@ -19,11 +23,9 @@
   # nativeCheckInputs
   ctestCheckHook,
 
-  # checkInputs = [
-  example-robot-data,
-
   casadiSupport ? true,
   collisionSupport ? true,
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,8 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
 
   postPatch = ''
     # silence matplotlib warning
@@ -54,9 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
+    example-robot-data
     jrl-cmakemodules
   ];
 
@@ -74,10 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     ctestCheckHook
   ];
 
-  checkInputs = [
-    example-robot-data
-  ];
-
   disabledTests =
     lib.optionals stdenv.hostPlatform.isDarwin [
       # Disable test that fails on darwin
@@ -89,12 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
       "test-cpp-algorithm-utils-force"
     ];
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+  cmakeFlags = [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_CASADI_SUPPORT" casadiSupport)
     (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
-    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
-  ];
+    (lib.cmakeBool "INSTALL_DOCUMENTATION" withDoc)
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   doCheck = true;
 
diff --git a/pkgs/development/python-modules/pinocchio/default.nix b/pkgs/development/python-modules/pinocchio/default.nix
index 9044a4e3153b..41536e862f41 100644
--- a/pkgs/development/python-modules/pinocchio/default.nix
+++ b/pkgs/development/python-modules/pinocchio/default.nix
@@ -34,7 +34,7 @@ toPythonModule (
     ++ super.propagatedBuildInputs
     ++ lib.optional buildStandalone pinocchio;
 
-    checkInputs = super.checkInputs ++ [
+    checkInputs = (super.checkInputs or [ ]) ++ [
       matplotlib
       pybind11
     ];
