From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: don't set default nvcc arch flags
Date: Mon, 29 Jun 2026 04:07:00 +0000
Message-ID: <536525.patch.b0208caf82c6@nixpkgs.nixlore.dev>
In-Reply-To: <536525@nixpkgs.nixlore.dev>
References: <536525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536525/commits/b0208caf82c6d5f61cd006eac513ebe8423e0bfd
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build failure when using cudaPackages_13:

> Unsupported gpu architecture 'compute_53'
---
 pkgs/by-name/ct/ctranslate2/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index 812a6d88286f..35e175647aaf 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -51,6 +51,13 @@ stdenv'.mkDerivation (finalAttrs: {
         'CMAKE_MINIMUM_REQUIRED(VERSION 3.10 FATAL_ERROR)'
 
     sed -e '1i #include <cstdint>' -i third_party/cxxopts/include/cxxopts.hpp
+
+    # Prevent setting the default nvcc arch flags, which can be
+    # ones that don't work with the current CUDA version
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'list(APPEND CUDA_NVCC_FLAGS ''${ARCH_FLAGS})' \
+        ""
   '';
 
   nativeBuildInputs = [
