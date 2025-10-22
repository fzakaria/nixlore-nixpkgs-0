From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudcompare: fix for CMake v4
Date: Wed, 22 Oct 2025 09:05:38 +0000
Message-ID: <454492.patch.fda6d7123c71@nixpkgs.nixlore.dev>
In-Reply-To: <454492@nixpkgs.nixlore.dev>
References: <454492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454492/commits/fda6d7123c71257128cf538c6bb8c9bea267ee30
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of https://github.com/NixOS/nixpkgs/issues/445447
---
 pkgs/by-name/cl/cloudcompare/package.nix | 34 +++++++++++++++++++-----
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cl/cloudcompare/package.nix b/pkgs/by-name/cl/cloudcompare/package.nix
index 496b0e7a761e..9967a42b0304 100644
--- a/pkgs/by-name/cl/cloudcompare/package.nix
+++ b/pkgs/by-name/cl/cloudcompare/package.nix
@@ -13,6 +13,7 @@
   gmp,
   laszip,
   mpfr,
+  nanoflann,
   pcl,
   libsForQt5,
   onetbb,
@@ -20,18 +21,36 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cloudcompare";
   version = "2.13.2";
 
   src = fetchFromGitHub {
     owner = "CloudCompare";
     repo = "CloudCompare";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-a/0lf3Mt5ZpLFRM8jAoqZer8pY1ROgPRY4dPt34Bk3E=";
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # unvendor nanoflann to fix build with CMake v4
+    substituteInPlace libs/qCC_db/extern/CCCoreLib/CMakeLists.txt --replace-fail \
+      "add_subdirectory( extern/nanoflann EXCLUDE_FROM_ALL )" \
+      "find_package(nanoflann REQUIRED CONFIG)"
+
+    # ref. https://github.com/CloudCompare/CloudCompare/pull/2011
+    # merged upstream but not applying because of git submodules
+    substituteInPlace \
+      plugins/core/IO/qStepCADImport/CMakeLists.txt \
+      plugins/core/Standard/qColorimetricSegmenter/CMakeLists.txt \
+      plugins/core/Standard/qMasonry/qAutoSeg/CMakeLists.txt \
+      plugins/core/Standard/qMasonry/qManualSeg/CMakeLists.txt \
+      --replace-fail \
+      "cmake_minimum_required( VERSION 3.0 )" \
+      "cmake_minimum_required( VERSION 3.5 )"
+  '';
+
   nativeBuildInputs = [
     cmake
     eigen # header-only
@@ -48,6 +67,7 @@ stdenv.mkDerivation rec {
     gmp
     laszip
     mpfr
+    nanoflann
     pcl
     libsForQt5.qtbase
     libsForQt5.qtsvg
@@ -149,12 +169,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  meta = with lib; {
+  meta = {
     description = "3D point cloud and mesh processing software";
     homepage = "https://cloudcompare.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ nh2 ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ nh2 ];
     mainProgram = "CloudCompare";
-    platforms = with platforms; linux; # only tested here; might work on others
+    platforms = with lib.platforms; linux; # only tested here; might work on others
   };
-}
+})
