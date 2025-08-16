From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gpt4all-cuda: use gcc12 for cuda (fixes build)
Date: Sat, 16 Aug 2025 07:30:19 +0000
Message-ID: <434165.patch.df4973b11a17@nixpkgs.nixlore.dev>
In-Reply-To: <434165@nixpkgs.nixlore.dev>
References: <434165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434165/commits/df4973b11a171beb5f49b96348371c162269f7bd
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt4all/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gp/gpt4all/package.nix b/pkgs/by-name/gp/gpt4all/package.nix
index fbc125b5e854..2735ff84efb5 100644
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
@@ -53,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     autoAddDriverRunpath
   ];
 
+  # Override environment to force nvcc to use the correct host compiler
+  preBuild = lib.optionalString cudaSupport ''
+    export NVCC_APPEND_FLAGS="--compiler-bindir ${gcc12Stdenv.cc}/bin"
+  '';
+
   buildInputs = [
     duckx
     fmt
@@ -86,6 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/nomic-ai/gpt4all/issues/3468
     (lib.cmakeBool "LLMODEL_KOMPUTE" false)
   ]
+  ++ lib.optionals cudaSupport [
+    "-DCUDA_HOST_COMPILER=${gcc12Stdenv.cc}/bin/c++"
+    "-DCMAKE_CUDA_HOST_COMPILER=${gcc12Stdenv.cc}/bin/c++"
+  ]
   ++ lib.optionals (!cudaSupport) [
     (lib.cmakeBool "LLMODEL_CUDA" false)
   ];
