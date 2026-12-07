From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensplat: drop dependencies vendored upstream since 1.2.0
Date: Mon, 07 Dec 2026 23:55:27 +0000
Message-ID: <599017.patch.f5d1dbde80c4@nixpkgs.nixlore.dev>
In-Reply-To: <599017@nixpkgs.nixlore.dev>
References: <599017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599017/commits/f5d1dbde80c468e9aa6e032efba959419aa90f4c
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSplat 1.2.0 copies nlohmann_json, nanoflann, cxxopts, glm, zlib and zstd into its vendor directory. Remove these unused inputs and the FETCHCONTENT flag that CMake now reports as unused.

See https://github.com/WebODM/OpenSplat/pull/244

Assisted-By: Claude Code Opus 5.5
---
 pkgs/by-name/op/opensplat/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 3fd1d49bf361..c5d30c904cf7 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -6,12 +6,6 @@
   fetchFromGitHub,
   python3,
   opencv,
-  nlohmann_json,
-  nanoflann,
-  glm,
-  cxxopts,
-  zlib,
-  zstd,
   nix-update-script,
   config,
   cudaSupport ? config.cudaSupport,
@@ -82,15 +76,9 @@ stdenv'.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    nlohmann_json
-    nanoflann
-    glm
-    cxxopts
     torch.cxxdev
     torch
     opencv
-    zlib
-    zstd
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.clr
@@ -124,7 +112,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
-    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
   ]
   ++ lib.optionals rocmSupport [
     (lib.cmakeFeature "GPU_RUNTIME" "HIP")
