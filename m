From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzint: 2.15.0 -> 2.16.0
Date: Tue, 30 Dec 2025 07:40:48 +0000
Message-ID: <475247.patch.adafff0caa8e@nixpkgs.nixlore.dev>
In-Reply-To: <475247@nixpkgs.nixlore.dev>
References: <475247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475247/commits/adafff0caa8ee5ac2cd544dd6a46dec2e7dc4fc5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/zint/zint/blob/2.16.0/ChangeLog
---
 .../fix-installation-of-cmake-files.patch     | 39 -------------------
 pkgs/by-name/zi/zint-qt/package.nix           | 10 +----
 2 files changed, 2 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch

diff --git a/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch b/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch
deleted file mode 100644
index 7bbe0b23508c..000000000000
--- a/pkgs/by-name/zi/zint-qt/fix-installation-of-cmake-files.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From ba86d5d0826d221075329aaf67f1f4f8f868550f Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Sandro=20J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
-Date: Fri, 11 Apr 2025 03:24:38 +0200
-Subject: [PATCH] Fix installation of cmake files
-
-When binaries, libs and development files like include or cmake files
-are installed to different target directories then those where before
-relatively installed to the binary and not in the correct directory
-where other development related files where installed.
-
-Tested inside of nixpkgs with zxing using the system library of zint.
----
- CMakeLists.txt         | 2 +-
- backend/CMakeLists.txt | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 6f7cf220..ecfe53c3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -201,4 +201,4 @@ if(ZINT_UNINSTALL)
- endif()
- 
- configure_file("zint-config.cmake.in" "zint-config.cmake" @ONLY)
--install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
-+install(FILES "${CMAKE_CURRENT_BINARY_DIR}/zint-config.cmake" DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
-diff --git a/backend/CMakeLists.txt b/backend/CMakeLists.txt
-index 45538515..1e7e40b3 100644
---- a/backend/CMakeLists.txt
-+++ b/backend/CMakeLists.txt
-@@ -131,7 +131,7 @@ endif()
- if(ZINT_STATIC)
-     install(TARGETS zint-static EXPORT zint-targets ${INSTALL_TARGETS_DEFAULT_ARGS})
- endif()
--install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_DATADIR}/zint")
-+install(EXPORT zint-targets NAMESPACE zint:: DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/zint")
- install(FILES zint.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR} COMPONENT Devel)
- 
- if(ZINT_TEST)
diff --git a/pkgs/by-name/zi/zint-qt/package.nix b/pkgs/by-name/zi/zint-qt/package.nix
index d9f17db0293b..f3fa6fceaacd 100644
--- a/pkgs/by-name/zi/zint-qt/package.nix
+++ b/pkgs/by-name/zi/zint-qt/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zint${lib.optionalString withGUI "-qt"}";
-  version = "2.15.0";
+  version = "2.16.0";
 
   outputs = [
     "out"
@@ -24,15 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "zint";
     repo = "zint";
     tag = finalAttrs.version;
-    hash = "sha256-+dXIU66HIS2mE0pa99UemMMFBGCYjupUX8P7q3G7Nis=";
+    hash = "sha256-5zVGtnm6QdehDL+R7ZNq7AdgUIOIySPWGlS6GbJK+/4=";
   };
 
-  patches = [
-    # Fix cmake file installation
-    # https://github.com/zint/zint/pull/8
-    ./fix-installation-of-cmake-files.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
