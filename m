From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpupad: 2.7.0 -> 3.1.0
Date: Sat, 28 Mar 2026 15:27:12 +0000
Message-ID: <504388.patch.3eda513d14f2@nixpkgs.nixlore.dev>
In-Reply-To: <504388@nixpkgs.nixlore.dev>
References: <504388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504388/commits/3eda513d14f2f1056cea35b7f82950b6e2c07415
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gp/gpupad/glslang-use-combined-lib.patch     | 16 ----------------
 pkgs/by-name/gp/gpupad/package.nix               | 16 ++--------------
 2 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch

diff --git a/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch b/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch
deleted file mode 100644
index 6a1f7f6cb5d0..000000000000
--- a/pkgs/by-name/gp/gpupad/glslang-use-combined-lib.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a05c447..20a5c98 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -276,8 +276,8 @@ endif()
- 
- # link glslang
- find_package(glslang CONFIG REQUIRED)
--target_link_libraries(${PROJECT_NAME} PRIVATE glslang::OSDependent glslang::glslang 
--    glslang::MachineIndependent glslang::GenericCodeGen glslang::glslang-default-resource-limits 
-+target_link_libraries(${PROJECT_NAME} PRIVATE glslang::glslang 
-+    glslang::glslang-default-resource-limits 
--    glslang::SPVRemapper glslang::SPIRV)
-+    glslang::SPIRV)
- 
- # link SPIRV-Cross
diff --git a/pkgs/by-name/gp/gpupad/package.nix b/pkgs/by-name/gp/gpupad/package.nix
index 69ec7e4756b7..7a4def555547 100644
--- a/pkgs/by-name/gp/gpupad/package.nix
+++ b/pkgs/by-name/gp/gpupad/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
 
   glslang,
@@ -17,27 +16,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpupad";
-  version = "2.7.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "gpupad";
     tag = finalAttrs.version;
-    hash = "sha256-Y0LNz8qHNfYhkh+ukJFi56zdaNIy5Gfvena+gSo0oOo=";
+    hash = "sha256-eZ9RhFPk7eV5xmp112E71xOc55GFkI0G8WTvyjxqGsM=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # the current version of glslang no longer separates its libs into sublibs
-    ./glslang-use-combined-lib.patch
-
-    (fetchpatch {
-      name = "add-missing-inline.patch";
-      url = "https://github.com/houmain/gpupad/commit/52fcb3619e5e2698a8c11a97668670a5cd0531a8.patch";
-      hash = "sha256-FnC5uKickZVPVr+y1Thvtk+Xi38V0AHBYGU+x64EXrA=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
