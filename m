From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cgal_5: migrate to by-name
Date: Sun, 23 Aug 2026 23:25:36 +0000
Message-ID: <555893.patch.15d2abd8d72e@nixpkgs.nixlore.dev>
In-Reply-To: <555893@nixpkgs.nixlore.dev>
References: <555893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555893/commits/15d2abd8d72ec4b9e78628fb354de287b99ff4ba
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgal/5.nix             | 46 --------------------------
 pkgs/by-name/cg/cgal_5/cgal_path.patch | 15 +++++++++
 pkgs/by-name/cg/cgal_5/package.nix     | 46 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 --
 4 files changed, 61 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/cg/cgal/5.nix
 create mode 100644 pkgs/by-name/cg/cgal_5/cgal_path.patch
 create mode 100644 pkgs/by-name/cg/cgal_5/package.nix

diff --git a/pkgs/by-name/cg/cgal/5.nix b/pkgs/by-name/cg/cgal/5.nix
deleted file mode 100644
index d06d1734056b..000000000000
--- a/pkgs/by-name/cg/cgal/5.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  boost,
-  gmp,
-  mpfr,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cgal";
-  version = "5.6.3";
-
-  src = fetchurl {
-    url = "https://github.com/CGAL/cgal/releases/download/v${finalAttrs.version}/CGAL-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FcdDyzldGghVuQYlJfOuDNQEhkiaz+fOFFfDcQqzQRE=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  # note: optional component libCGAL_ImageIO would need zlib and opengl;
-  #   there are also libCGAL_Qt{3,4} omitted ATM
-  buildInputs = [
-    boost
-    gmp
-    mpfr
-  ];
-  nativeBuildInputs = [ cmake ];
-
-  patches = [ ./cgal_path.patch ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Computational Geometry Algorithms Library";
-    homepage = "http://cgal.org";
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
-    platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.raskin ];
-  };
-})
diff --git a/pkgs/by-name/cg/cgal_5/cgal_path.patch b/pkgs/by-name/cg/cgal_5/cgal_path.patch
new file mode 100644
index 000000000000..68eec5fbb21f
--- /dev/null
+++ b/pkgs/by-name/cg/cgal_5/cgal_path.patch
@@ -0,0 +1,15 @@
+--- Installation/cmake/modules/CGALConfig_install.cmake.in.original	2019-07-10 10:39:12.377022659 -0700
++++ Installation/cmake/modules/CGALConfig_install.cmake.in	2019-07-10 10:47:24.310154928 -0700
+@@ -45,9 +45,9 @@
+ set(CGAL_SHARED_LINKER_FLAGS_DEBUG_INIT   "@CMAKE_SHARED_LINKER_FLAGS_DEBUG@" )
+ set(CGAL_BUILD_TYPE_INIT                  "@CMAKE_BUILD_TYPE@" )
+
+-set(CGAL_INCLUDE_DIRS  "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_INC_DIR@" )
+-set(CGAL_MODULES_DIR   "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_CMAKE_DIR@" )
+-set(CGAL_LIBRARIES_DIR "${CGAL_INSTALL_PREFIX}/@CGAL_INSTALL_LIB_DIR@" )
++set(CGAL_INCLUDE_DIRS  "@CGAL_INSTALL_INC_DIR@" )
++set(CGAL_MODULES_DIR   "@CGAL_INSTALL_CMAKE_DIR@" )
++set(CGAL_LIBRARIES_DIR "@CGAL_INSTALL_LIB_DIR@" )
+
+ # If CGAL_ImageIO is built, tell if it was linked with Zlib.
+ set(CGAL_ImageIO_USE_ZLIB                 "@CGAL_ImageIO_USE_ZLIB@" )
diff --git a/pkgs/by-name/cg/cgal_5/package.nix b/pkgs/by-name/cg/cgal_5/package.nix
new file mode 100644
index 000000000000..d06d1734056b
--- /dev/null
+++ b/pkgs/by-name/cg/cgal_5/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  boost,
+  gmp,
+  mpfr,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cgal";
+  version = "5.6.3";
+
+  src = fetchurl {
+    url = "https://github.com/CGAL/cgal/releases/download/v${finalAttrs.version}/CGAL-${finalAttrs.version}.tar.xz";
+    hash = "sha256-FcdDyzldGghVuQYlJfOuDNQEhkiaz+fOFFfDcQqzQRE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # note: optional component libCGAL_ImageIO would need zlib and opengl;
+  #   there are also libCGAL_Qt{3,4} omitted ATM
+  buildInputs = [
+    boost
+    gmp
+    mpfr
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  patches = [ ./cgal_path.patch ];
+
+  doCheck = false;
+
+  meta = {
+    description = "Computational Geometry Algorithms Library";
+    homepage = "http://cgal.org";
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.raskin ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35b23ad6b69a..c9a2bcd21037 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -324,8 +324,6 @@ with pkgs;
 
   cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
 
-  cgal_5 = callPackage ../by-name/cg/cgal/5.nix { };
-
   checkpointBuildTools = callPackage ../build-support/checkpoint-build.nix { };
 
   celeste-classic-pm = pkgs.celeste-classic.override {
