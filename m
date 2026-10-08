From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensubdiv: backport fix for occasional CUDA build failure
Date: Thu, 08 Oct 2026 20:25:54 +0000
Message-ID: <571864.patch.c6af72530794@nixpkgs.nixlore.dev>
In-Reply-To: <571864@nixpkgs.nixlore.dev>
References: <571864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571864/commits/c6af72530794929338e0e948967a7141865606cc
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And remove the corresponding non-deterministic workaround.
---
 pkgs/by-name/op/opensubdiv/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index abcfd764bfa6..748bea3597a2 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   libxxf86vm,
@@ -42,6 +43,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   patches = [
     # Prevent CMake from generating a redundant nested path like /nix/store/.../nix/store/...
     ./cmake-config.patch
+    (fetchpatch2 {
+      # Fix https://github.com/PixarAnimationStudios/OpenSubdiv/issues/1313
+      url = "https://github.com/PixarAnimationStudios/OpenSubdiv/commit/44829e1f4b3cac5b5f3c01874eaa32c8135d48eb.patch?full_index=1";
+      hash = "sha256-//GLW/2qF5US+93jFEnZh3k+QFqvjUe/H5ZPh9/rBd4=";
+    })
   ];
 
   # cudaThreadSynchronize was deprecated and removed in CUDA 13
@@ -111,15 +117,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       (lib.cmakeFeature "OSD_CUDA_NVCC_FLAGS" (lib.concatStringsSep " " cudaPackages.flags.gencode))
     ];
 
-  preBuild =
-    let
-      maxBuildCores = 12;
-    in
-    # https://github.com/PixarAnimationStudios/OpenSubdiv/issues/1313
-    lib.optionalString cudaSupport ''
-      NIX_BUILD_CORES=$(( NIX_BUILD_CORES < ${toString maxBuildCores} ? NIX_BUILD_CORES : ${toString maxBuildCores} ))
-    '';
-
   postInstall =
     if hostPlatform.isWindows then
       ''
