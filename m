From: "JacquesHumule" <github@jakumule.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] projectm-sdl-cpp: 0-unstable-2026-01-20 -> 2.0.0-pre1
Date: Tue, 09 Jun 2026 21:57:04 +0000
Message-ID: <530104.patch.06add38f67a2@nixpkgs.nixlore.dev>
In-Reply-To: <530104@nixpkgs.nixlore.dev>
References: <530104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530104/commits/06add38f67a2d661a9b53243920795b5232296c0
X-GitHub-Login: jakumule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 30 +++++---------------
 1 file changed, 7 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index 54cfc3a09066..3ad87493c26b 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ninja,
   libprojectm,
   libGL,
   libx11,
@@ -12,33 +13,21 @@
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "projectm-sdl-cpp";
-  version = "0-unstable-2026-01-20";
+  version = "2.0.0-pre1";
 
   src = fetchFromGitHub {
     owner = "projectM-visualizer";
     repo = "frontend-sdl-cpp";
-    rev = "7a07229428c51378f43843cf160bcddc21ef70ff";
-    hash = "sha256-hz1Au5Gn10Yi5f7d7UiQOHTCU00Ze5UoQ40jirg54Pc=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-JCnvlX1pQeLsqI/74tBGKd2ONydABqulOZ8kghiDn8s=";
     fetchSubmodules = true;
   };
 
-  # Probably an artifact of the vcpkg package
-  postPatch = ''
-    substituteInPlace ImGui.cmake \
-      --replace-fail "SDL2::SDL2main" ""
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail "SDL2::SDL2main" ""
-  '';
-
-  cmakeFlags = [
-    # Doesn't seem to be present in the source tree, so the installation fails if enabled
-    (lib.cmakeBool "ENABLE_DESKTOP_ICON" false)
-  ];
-
   nativeBuildInputs = [
     cmake
+    ninja
   ];
 
   buildInputs = [
@@ -50,13 +39,8 @@ stdenv.mkDerivation {
     SDL2
   ];
 
-  # poco 1.14 requires c++17
-  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu++17" ];
-
   strictDeps = true;
 
-  passthru.updateScript = unstableGitUpdater { };
-
   meta = {
     description = "Standalone application based on libprojectM and libSDL that turns your desktop audio into awesome visuals";
     homepage = "https://github.com/projectM-visualizer/frontend-sdl-cpp";
@@ -66,4 +50,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # TODO build probably needs some fixing
   };
-}
+})
