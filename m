From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ivan: 059-unstable-2025-02-20 -> 059-unstable-2026-10-13
Date: Tue, 13 Oct 2026 06:51:53 +0000
Message-ID: <573510.patch.98d91daf899a@nixpkgs.nixlore.dev>
In-Reply-To: <573510@nixpkgs.nixlore.dev>
References: <573510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573510/commits/98d91daf899af9ae291802b619d994be80c2781f
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivan/cmake.patch | 19 -------------------
 pkgs/by-name/iv/ivan/package.nix | 16 ++++++----------
 2 files changed, 6 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/iv/ivan/cmake.patch

diff --git a/pkgs/by-name/iv/ivan/cmake.patch b/pkgs/by-name/iv/ivan/cmake.patch
deleted file mode 100644
index 4c02ce1c96aa..000000000000
--- a/pkgs/by-name/iv/ivan/cmake.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-From bbfcbd7c039ddcfc3f419a4a45eee0076696fd39 Mon Sep 17 00:00:00 2001
-From: ryfactor <6005108+ryfactor@users.noreply.github.com>
-Date: Fri, 13 Jun 2025 11:00:58 +1200
-Subject: [PATCH] Update CMake min version to 3.5
-
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e2358bad4..95db47bc7 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 2.8.12.2)
-+cmake_minimum_required(VERSION 3.5)
- project(ivan CXX C)
- 
- set(CMAKE_MODULE_PATH "${CMAKE_SOURCE_DIR}/cmake")
diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
index 40f90d4dc5b1..9cff63c9ac23 100644
--- a/pkgs/by-name/iv/ivan/package.nix
+++ b/pkgs/by-name/iv/ivan/package.nix
@@ -8,26 +8,22 @@
   SDL2_mixer,
   alsa-lib,
   libpng,
-  pcre,
+  pcre2,
   makeDesktopItem,
   copyDesktopItems,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ivan";
-  version = "059-unstable-2025-02-20";
+  version = "059-unstable-2026-10-15";
 
   src = fetchFromGitHub {
     owner = "Attnam";
     repo = "ivan";
-    rev = "0000b8621bb767b594802e663686d3a1da2c5060";
-    hash = "sha256-vqrQozsNrqW4oqoJ4V5E15AsMEuHq+pyZz7EtiA5euE=";
+    rev = "fd169a587b19f4a53b16f2c7a920113473b2410b";
+    hash = "sha256-oNGcySuKzagORChecaXqpyinCt8lKdHSnUWa+Tbflqc=";
   };
 
-  patches = [
-    ./cmake.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -39,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_mixer
     alsa-lib
     libpng
-    pcre
+    pcre2
   ];
 
   hardeningDisable = [ "all" ];
@@ -55,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     (makeDesktopItem {
       name = finalAttrs.pname;
       exec = finalAttrs.pname;
-      icon = "ivan.png";
+      icon = "ivan";
       desktopName = "IVAN";
       genericName = finalAttrs.pname;
       categories = [
