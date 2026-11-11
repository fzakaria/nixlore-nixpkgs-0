From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2026-09-04 -> 0-unstable-2026-09-20
Date: Wed, 11 Nov 2026 23:34:53 +0000
Message-ID: <586968.patch.d6adcd67c591@nixpkgs.nixlore.dev>
In-Reply-To: <586968@nixpkgs.nixlore.dev>
References: <586968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586968/commits/d6adcd67c59127fb6ccf8406f4883963e470dc38
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled glslang submodule was updated upstream and now includes
the GCC 15 fix, so drop our patch. The new glslang enables its SPIR-V
optimizer by default, which requires SPIRV-Tools; disable it with
ENABLE_OPT=OFF like upstream's libretro CI does.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/citra.nix  | 15 ++++++---------
 .../cores/patches/citra-gcc-15.patch              | 13 -------------
 2 files changed, 6 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/li/libretroPackages/cores/patches/citra-gcc-15.patch

diff --git a/pkgs/by-name/li/libretroPackages/cores/citra.nix b/pkgs/by-name/li/libretroPackages/cores/citra.nix
index 227daaf8b80c..5d2963e8aea5 100644
--- a/pkgs/by-name/li/libretroPackages/cores/citra.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/citra.nix
@@ -9,21 +9,16 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "e4cbe379bfa8990af706977d699e16a618523778";
-    hash = "sha256-rROcJpctx73DI4AGU7QBaFkPAmsCDNQnj8WRynTC9Fk=";
+    rev = "a0483e9abe8134ae6b290cdca7d49cb77689f05b";
+    hash = "sha256-o0B/y2gMhZE+29LUmnXubQ6BJBDlU7ItqsYbQhylEFA=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix build with GCC 15. See https://github.com/KhronosGroup/glslang/pull/3684.
-    ./patches/citra-gcc-15.patch
-  ];
-
   makefile = "Makefile";
 
   extraBuildInputs = [
@@ -34,7 +29,7 @@ mkLibretroCore {
 
   extraNativeBuildInputs = [ cmake ];
 
-  # https://github.com/libretro/citra/blob/a31aff7e1a3a66f525b9ea61633d2c5e5b0c8b31/.gitlab-ci.yml#L6
+  # https://github.com/libretro/citra/blob/a0483e9abe8134ae6b290cdca7d49cb77689f05b/.gitlab-ci.yml#L6
   cmakeFlags = with lib.strings; [
     (cmakeBool "ENABLE_TESTS" false)
     (cmakeBool "ENABLE_DEDICATED_ROOM" false)
@@ -46,6 +41,8 @@ mkLibretroCore {
     (cmakeBool "ENABLE_LIBUSB" false)
     (cmakeBool "CITRA_ENABLE_BUNDLE_TARGET" false)
     (cmakeBool "CITRA_WARNINGS_AS_ERRORS" false)
+    # glslang's SPIR-V optimizer needs SPIRV-Tools, which is not vendored
+    (cmakeBool "ENABLE_OPT" false)
     # Workaround the following error:
     # > CMake Error at 3rdparty/libzip/libzip/CMakeLists.txt:1 (cmake_minimum_required):
     # > Compatibility with CMake < 3.5 has been removed from CMake.
diff --git a/pkgs/by-name/li/libretroPackages/cores/patches/citra-gcc-15.patch b/pkgs/by-name/li/libretroPackages/cores/patches/citra-gcc-15.patch
deleted file mode 100644
index bb4595acb551..000000000000
--- a/pkgs/by-name/li/libretroPackages/cores/patches/citra-gcc-15.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Submodule externals/glslang contains modified content
-diff --git a/externals/glslang/SPIRV/SpvBuilder.h b/externals/glslang/SPIRV/SpvBuilder.h
-index 02e9cf40..40efd59c 100644
---- a/externals/glslang/SPIRV/SpvBuilder.h
-+++ b/externals/glslang/SPIRV/SpvBuilder.h
-@@ -56,6 +56,7 @@ namespace spv {
- }
- 
- #include <algorithm>
-+#include <cstdint>
- #include <map>
- #include <memory>
- #include <set>
