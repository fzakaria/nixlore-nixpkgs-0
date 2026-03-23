From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.geonames: 0.3.1 -> 0.3.2
Date: Mon, 23 Mar 2026 12:28:43 +0000
Message-ID: <502576.patch.5779cdd61724@nixpkgs.nixlore.dev>
In-Reply-To: <502576@nixpkgs.nixlore.dev>
References: <502576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502576/commits/5779cdd617242f29d5a2c2a02290660451df5656
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../1001-geonames-cmake4-compat.patch         | 37 -------------------
 .../lomiri/development/geonames/default.nix   | 20 +++++-----
 2 files changed, 9 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/development/geonames/1001-geonames-cmake4-compat.patch

diff --git a/pkgs/desktops/lomiri/development/geonames/1001-geonames-cmake4-compat.patch b/pkgs/desktops/lomiri/development/geonames/1001-geonames-cmake4-compat.patch
deleted file mode 100644
index e338b8824a9d..000000000000
--- a/pkgs/desktops/lomiri/development/geonames/1001-geonames-cmake4-compat.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 3dea0cc91b579de5e2c9db811f2e9e34079d3733 Mon Sep 17 00:00:00 2001
-From: Mike Gabriel <mike.gabriel@das-netzwerkteam.de>
-Date: Mon, 1 Sep 2025 13:22:26 +0200
-Subject: [PATCH] {CMakeLists.txt,cmake/GtkDocScanGObjWrapper.cmake}: Bump
- cmake_minimum_required() to version 3.10.
-
----
- CMakeLists.txt                    | 2 +-
- cmake/GtkDocScanGObjWrapper.cmake | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5fbff8a..e7b863e 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.0)
-+cmake_minimum_required(VERSION 3.10)
- project(geonames VERSION 0.3.1 LANGUAGES C)
- 
- include(GNUInstallDirs)
-diff --git a/cmake/GtkDocScanGObjWrapper.cmake b/cmake/GtkDocScanGObjWrapper.cmake
-index b187ebb..b026ed0 100644
---- a/cmake/GtkDocScanGObjWrapper.cmake
-+++ b/cmake/GtkDocScanGObjWrapper.cmake
-@@ -20,7 +20,7 @@
- 
- # This is needed for find_package(PkgConfig) to work correctly --
- # CMAKE_MINIMUM_REQUIRED_VERSION needs to be defined.
--cmake_minimum_required(VERSION 3.2)
-+cmake_minimum_required(VERSION 3.10)
- 
- if(NOT APPLE)
-     # We use pkg-config to find glib et al
--- 
-GitLab
-
diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
index 879cfdcd5230..fee15718c8a8 100644
--- a/pkgs/desktops/lomiri/development/geonames/default.nix
+++ b/pkgs/desktops/lomiri/development/geonames/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geonames";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/geonames";
-    rev = finalAttrs.version;
-    hash = "sha256-AhRnUoku17kVY0UciHQXFDa6eCH6HQ4ZGIOobCaGTKQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-jXjhhCrY0tURd4N4D5weCJEckS5cctUfBgpGLTkC2cI=";
   };
 
   outputs = [
@@ -42,12 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     "devdoc"
   ];
 
-  patches = [
-    # Fix compat with CMake 4
-    # Remove when https://gitlab.com/ubports/development/core/geonames/-/merge_requests/4 merged & in release
-    ./1001-geonames-cmake4-compat.patch
-  ];
-
   postPatch = ''
     patchShebangs src/generate-locales.sh tests/setup-test-env.sh
   '';
@@ -105,7 +99,10 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
     updateScript = gitUpdater { };
   };
 
@@ -120,7 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Cross requires hostPlatform emulation during build
     # https://gitlab.com/ubports/development/core/geonames/-/issues/1
     broken =
-      stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.emulatorAvailable buildPackages;
+      !lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform
+      && !stdenv.hostPlatform.emulatorAvailable buildPackages;
     pkgConfigModules = [
       "geonames"
     ];
