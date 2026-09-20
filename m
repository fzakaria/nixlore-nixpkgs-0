From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firestarter: remove `cudatoolkit`
Date: Sun, 20 Sep 2026 19:11:31 +0000
Message-ID: <565313.patch.731b697c44b6@nixpkgs.nixlore.dev>
In-Reply-To: <565313@nixpkgs.nixlore.dev>
References: <565313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565313/commits/731b697c44b6305e8a62611d93759f0ecb2ece0d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fi/firestarter/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/firestarter/package.nix b/pkgs/by-name/fi/firestarter/package.nix
index 4ee154b6c3a2..660b3239c365 100644
--- a/pkgs/by-name/fi/firestarter/package.nix
+++ b/pkgs/by-name/fi/firestarter/package.nix
@@ -9,13 +9,12 @@
   glibc,
   git,
   pkg-config,
-  cudaPackages ? { },
-  withCuda ? false,
+  config,
+  cudaPackages,
+  withCuda ? config.cudaSupport,
 }:
 
 let
-  inherit (cudaPackages) cudatoolkit;
-
   hwloc = stdenv.mkDerivation rec {
     pname = "hwloc";
     version = "2.2.0";
@@ -61,11 +60,14 @@ stdenv.mkDerivation rec {
   pname = "firestarter";
   version = "2.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tud-zih-energy";
     repo = "FIRESTARTER";
     tag = "v${version}";
-    sha256 = "1ik6j1lw5nldj4i3lllrywqg54m9i2vxkxsb2zr4q0d2rfywhn23";
+    hash = "sha256-Q1jIvcuiAUzyF0v32beIqZLyMPeZUjoikY3awmmQZsY=";
     fetchSubmodules = true;
   };
 
@@ -83,6 +85,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals withCuda [
     addDriverRunpath
+    cudaPackages.cuda_nvcc
   ];
 
   buildInputs = [
@@ -92,14 +95,17 @@ stdenv.mkDerivation rec {
     if withCuda then
       [
         glibc_multi
-        cudatoolkit
+        cudaPackages.cuda_nvcc # crt/host_defines.h
+        cudaPackages.cuda_cudart
+        cudaPackages.libcublas
+        cudaPackages.libcurand
       ]
     else
       [ glibc.static ]
   );
 
   env = lib.optionalAttrs withCuda {
-    NIX_LDFLAGS = "-L${cudatoolkit}/lib/stubs";
+    NIX_LDFLAGS = "-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs";
   };
 
   cmakeFlags = [
