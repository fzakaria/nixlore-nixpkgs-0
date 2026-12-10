From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] mim-solvers: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:36 +0000
Message-ID: <600304.patch.2d9a6a635a77@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/2d9a6a635a774a8478d2928cdb88a9fdd0acee48
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mim-solvers/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index b1d37d948ce9..59ff34b3bc5e 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -1,13 +1,17 @@
 {
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  cmake,
   crocoddyl,
   ctestCheckHook,
-  fetchFromGitHub,
   jrl-cmakemodules,
-  lib,
   llvmPackages,
   proxsuite,
-  stdenv,
   nix-update-script,
+
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-t21zzUo+Oiqvr3lYN9v1lCeoki3I1FWPqo3gWzM6Kdw=";
   };
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  outputs = [
+    "out"
+  ]
+  ++ lib.optional withDoc "doc";
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
     jrl-cmakemodules
@@ -33,11 +45,12 @@ stdenv.mkDerivation (finalAttrs: {
     proxsuite
   ];
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+  cmakeFlags = [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_PROXSUITE" true)
     (lib.cmakeBool "BUILD_WITH_MULTITHREADS" crocoddyl.withMultithread)
-  ];
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   nativeCheckInputs = [
     ctestCheckHook
