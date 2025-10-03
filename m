From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scotch: doCheck
Date: Fri, 03 Oct 2025 08:48:33 +0000
Message-ID: <448176.patch.de2fad2151ba@nixpkgs.nixlore.dev>
In-Reply-To: <448176@nixpkgs.nixlore.dev>
References: <448176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448176/commits/de2fad2151badf232c150323fa27c13824ced67a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/scotch/fix-cmake-suffix-fortran-file.patch   | 13 +++++++++++++
 pkgs/by-name/sc/scotch/package.nix                  |  9 +++++++--
 2 files changed, 20 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sc/scotch/fix-cmake-suffix-fortran-file.patch

diff --git a/pkgs/by-name/sc/scotch/fix-cmake-suffix-fortran-file.patch b/pkgs/by-name/sc/scotch/fix-cmake-suffix-fortran-file.patch
new file mode 100644
index 000000000000..0c79c944b7f3
--- /dev/null
+++ b/pkgs/by-name/sc/scotch/fix-cmake-suffix-fortran-file.patch
@@ -0,0 +1,13 @@
+diff --git a/src/check/CMakeLists.txt b/src/check/CMakeLists.txt
+index 8c83ca1..8242c5a 100644
+--- a/src/check/CMakeLists.txt
++++ b/src/check/CMakeLists.txt
+@@ -90,7 +90,7 @@ function(suffix_fortran_file src)
+     "${CMAKE_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/CMakeTmp/cmake_sed_${file_we}.cmake"
+ "
+ file(READ \"${file_we}.tmp\" FILE_CONTENTS)
+-string(REGEX REPLACE \"SCOTCHMETISNAMEFU[ \\t\\r\\n]*\\\\(([A-Za-z0-9_]*)\\\\)\" \"\${SCOTCH_METIS_PREFIXFU}\\\\1\" FILE_CONTENTS \"\${FILE_CONTENTS}\")
++string(REGEX REPLACE \"SCOTCHMETISNAMEFU[ \\t\\r\\n]*\\\\(([A-Za-z0-9_]*)\\\\)\" \"${SCOTCH_METIS_PREFIXFU}\\\\1\" FILE_CONTENTS \"\${FILE_CONTENTS}\")
+ file(WRITE \"\${CMAKE_CURRENT_BINARY_DIR}/${file_we}\" \"\${FILE_CONTENTS}\")
+ "
+ )
diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index cdc572cbae56..c1a1d5ee89c3 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qeMgTkoM/RDsZa0T6hmrDLbLuSeR8WNxllyHSlkMVzA=";
   };
 
+  patches = [
+    ./fix-cmake-suffix-fortran-file.patch
+  ];
+
   outputs = [
     "bin"
     "dev"
@@ -39,8 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_PTSCOTCH" withPtScotch)
     # Prefix Scotch version of MeTiS routines
     (lib.cmakeBool "SCOTCH_METIS_PREFIX" true)
-    # building tests is broken with SCOTCH_METIS_PREFIX enabled, at least since 7.0.9
-    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   nativeBuildInputs = [
@@ -60,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
     mpi
   ];
 
+  doCheck = true;
+
   # SCOTCH provide compatibility with Metis/Parmetis interface.
   # We install the metis compatible headers to subdirectory to
   # avoid conflict with metis/parmetis.
