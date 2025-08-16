From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "fixup! use cudaPackages.backendStdenv.cc"
Date: Sat, 16 Aug 2025 07:30:21 +0000
Message-ID: <434165.patch.86c95163e2fa@nixpkgs.nixlore.dev>
In-Reply-To: <434165@nixpkgs.nixlore.dev>
References: <434165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434165/commits/86c95163e2faf25cabd4c60064bf6d7a6f9cab1c
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit de0eaab19a52ea961d1dd4b7adbfd8272355d70c.
---
 pkgs/by-name/gp/gpt4all/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index d79b781a3aa5..2735ff84efb5 100644
--- a/pkgs/by-name/gp/gpt4all/package.nix
+++ b/pkgs/by-name/gp/gpt4all/package.nix
@@ -2,6 +2,7 @@
   lib,
   config,
   stdenv,
+  gcc12Stdenv,
   fetchFromGitHub,
   fetchurl,
   cmake,
@@ -55,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Override environment to force nvcc to use the correct host compiler
   preBuild = lib.optionalString cudaSupport ''
-    export NVCC_APPEND_FLAGS="--compiler-bindir ${cudaPackages.backendStdenv.cc}/bin"
+    export NVCC_APPEND_FLAGS="--compiler-bindir ${gcc12Stdenv.cc}/bin"
   '';
 
   buildInputs = [
@@ -92,8 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LLMODEL_KOMPUTE" false)
   ]
   ++ lib.optionals cudaSupport [
-    "-DCUDA_HOST_COMPILER=${cudaPackages.backendStdenv.cc}/bin/c++"
-    "-DCMAKE_CUDA_HOST_COMPILER=${cudaPackages.backendStdenv.cc}/bin/c++"
+    "-DCUDA_HOST_COMPILER=${gcc12Stdenv.cc}/bin/c++"
+    "-DCMAKE_CUDA_HOST_COMPILER=${gcc12Stdenv.cc}/bin/c++"
   ]
   ++ lib.optionals (!cudaSupport) [
     (lib.cmakeBool "LLMODEL_CUDA" false)
