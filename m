From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mirtk: remove itk_5_2 dependency
Date: Thu, 31 Jul 2025 18:26:20 +0000
Message-ID: <429914.patch.d65f93924d18@nixpkgs.nixlore.dev>
In-Reply-To: <429914@nixpkgs.nixlore.dev>
References: <429914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429914/commits/d65f93924d187ebcfa65aa61fa3701e0eb0f12ff
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mirtk/default.nix         | 22 ++++++++-----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/science/biology/mirtk/default.nix b/pkgs/development/libraries/science/biology/mirtk/default.nix
index 6726fe3002bf..e1fbd437fef0 100644
--- a/pkgs/development/libraries/science/biology/mirtk/default.nix
+++ b/pkgs/development/libraries/science/biology/mirtk/default.nix
@@ -8,7 +8,6 @@
   eigen,
   libGLU,
   fltk,
-  itk,
   vtk,
   zlib,
   tbb,
@@ -28,18 +27,16 @@ stdenv.mkDerivation {
 
   cmakeFlags = [
     "-DWITH_VTK=ON"
-    "-DBUILD_ALL_MODULES=ON"
+    "-DMODULE_Deformable=ON"
+    "-DMODULE_Mapping=ON"
+    "-DMODULE_Scripting=ON"
+    "-DMODULE_Viewer=ON"
+    "-DMODULE_DrawEM=OFF"
     "-DWITH_TBB=ON"
-    "-DWITH_ITK=ON"
     "-DWITH_GIFTICLIB=ON"
     "-DWITH_NIFTILIB=ON"
   ];
 
-  # tries to download data during configuration
-  postPatch = ''
-    substituteInPlace Packages/DrawEM/CMakeLists.txt --replace "include(Atlases.cmake)" ""
-  '';
-
   # tests don't seem to be maintained and gtest fails to link with BUILD_TESTING=ON;
   # unclear if specific to Nixpkgs
   doCheck = false;
@@ -55,7 +52,6 @@ stdenv.mkDerivation {
     boost186
     eigen
     fltk
-    itk
     libGLU
     python3
     tbb
@@ -63,12 +59,12 @@ stdenv.mkDerivation {
     zlib
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/BioMedIA/MIRTK";
     description = "Medical image registration library and tools";
     mainProgram = "mirtk";
-    maintainers = with maintainers; [ bcdarwin ];
-    platforms = platforms.linux;
-    license = licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5062eb74a5fb..7c0e8e814fa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15201,7 +15201,7 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  mirtk = callPackage ../development/libraries/science/biology/mirtk { itk = itk_5_2; };
+  mirtk = callPackage ../development/libraries/science/biology/mirtk { };
 
   nest = callPackage ../applications/science/biology/nest { };
 
