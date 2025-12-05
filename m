From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-cpp: 3.0.2 -> 3.0.3
Date: Fri, 05 Dec 2025 19:31:28 +0000
Message-ID: <468204.patch.c03884c60408@nixpkgs.nixlore.dev>
In-Reply-To: <468204@nixpkgs.nixlore.dev>
References: <468204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468204/commits/c03884c604088472635353a024a995ec9fce12f2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-cpp/package.nix | 32 +++++++++++++------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index a23b2cf8cee8..0c9b7fe00237 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -2,43 +2,38 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch2,
   testers,
   gitUpdater,
+  boost,
   cmake,
   coreutils,
-  boost,
+  doxygen,
+  graphviz,
   gtest,
   lomiri,
   properties-cpp,
   pkg-config,
+  withDocumentation ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "process-cpp";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "ubports";
     repo = "development/core/lib-cpp/process-cpp";
     rev = finalAttrs.version;
-    hash = "sha256-UCNmD5Ea2wnEwG9gkt88TaX0vfS4SCaIOPRMeNFx80Y=";
+    hash = "sha256-PmlgzCEvBPC0k/pU6xneKINOGAas+hDWIrWUEkj+rDU=";
   };
 
   outputs = [
     "out"
     "dev"
-  ];
-
-  patches = [
-    # Fix compat with CMake 4
-    # Remove when version > 3.0.2
-    (fetchpatch2 {
-      name = "0001-process-cpp-Bump-cmake_minimum_required-to-version-3.10.patch";
-      url = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp/-/commit/c374b62cb79d668505c1c8dc55edddc938a573ba.diff";
-      hash = "sha256-2H6f+EAR7p4mb0ReNl8LaosPVF/CNRm+PiYV7tkOQ/w=";
-    })
+  ]
+  ++ lib.optionals withDocumentation [
+    "doc"
   ];
 
   postPatch = ''
@@ -56,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+  ]
+  ++ lib.optionals withDocumentation [
+    doxygen
+    graphviz
   ];
 
   buildInputs = [
@@ -66,7 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkInputs = [ gtest ];
 
-  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "PROCESS_CPP_ENABLE_DOC_GENERATION" withDocumentation)
+  ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
