From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] crocoddyl: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:31 +0000
Message-ID: <600304.patch.ac2ba88e8301@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/ac2ba88e8301fe839bf53866fe545491d1f020ce
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crocoddyl/package.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/crocoddyl/package.nix b/pkgs/by-name/cr/crocoddyl/package.nix
index d66f2c857466..d059e88bef11 100644
--- a/pkgs/by-name/cr/crocoddyl/package.nix
+++ b/pkgs/by-name/cr/crocoddyl/package.nix
@@ -1,18 +1,22 @@
 {
+  lib,
+
+  fetchFromGitHub,
+  stdenv,
+
+  cmake,
   blas,
   example-robot-data,
   jrl-cmakemodules,
-  fetchFromGitHub,
   fontconfig,
   ffmpeg,
   ipopt,
   lapack,
   llvmPackages,
-  lib,
   pinocchio,
-  stdenv,
 
   withMultithread ? true,
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,12 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
 
   strictDeps = true;
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   propagatedBuildInputs = [
     blas
@@ -54,12 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
   ];
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+  cmakeFlags = [
     (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_EXAMPLES" false)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_MULTITHREADS" withMultithread)
-  ];
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   passthru = { inherit withMultithread; };
 
