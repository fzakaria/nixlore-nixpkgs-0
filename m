From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adaptivecpp: 25.02.0 -> 25.10.0, llvmPackages_18 -> llvmPackages_20
Date: Thu, 13 Aug 2026 15:35:54 +0000
Message-ID: <552328.patch.7c6e3c03df88@nixpkgs.nixlore.dev>
In-Reply-To: <552328@nixpkgs.nixlore.dev>
References: <552328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552328/commits/7c6e3c03df8883c44b4ac85c0702c3b8943eee37
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/AdaptiveCpp/AdaptiveCpp/releases/tag/v25.10.0

switching to llvm 20 as per support matrix at:
https://github.com/AdaptiveCpp/AdaptiveCpp/blob/v25.10.0/doc/installing.md#compilation-flows
---
 pkgs/by-name/ad/adaptivecpp/package.nix | 11 +++++++----
 pkgs/by-name/ad/adaptivecpp/tests.nix   |  6 +++++-
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index 3c17cb88edbf..3b6f0ab73535 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  llvmPackages_18,
+  llvmPackages_20,
   python3,
   cmake,
   boost,
   libxml2,
   libffi,
+  numactl,
   makeWrapper,
   config,
   cudaPackages,
@@ -23,17 +24,17 @@
 }:
 let
   inherit (llvmPackages) stdenv;
-  llvmPackages = llvmPackages_18;
+  llvmPackages = llvmPackages_20;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "adaptivecpp";
-  version = "25.02.0";
+  version = "25.10.0";
 
   src = fetchFromGitHub {
     owner = "AdaptiveCpp";
     repo = "AdaptiveCpp";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-vXfw8+xn3/DYxUKp3QGdQ8sEbDwyk+8jDCyuvQOXigc=";
+    sha256 = "sha256-Z3YuBtR6TVCLQHZCA88oA5N10SnLATVv0/cvb8xwZWs=";
   };
 
   # do not use old FindCUDA cmake module
@@ -72,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libffi
     boost
     python3
+    numactl
     llvmPackages.openmp
     llvmPackages.libclang.dev
     llvmPackages.llvm
@@ -83,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # adaptivecpp makes use of clangs internal headers. Its cmake does not successfully discover them automatically on nixos, so we supply the path manually
   cmakeFlags = [
+    (lib.cmakeFeature "ACPP_LLD_PATH" (lib.getExe' llvmPackages.lld "ld.lld"))
     (lib.cmakeFeature "CLANG_INCLUDE_PATH" "${llvmPackages.libclang.dev}/include")
     (lib.cmakeBool "WITH_CPU_BACKEND" ompSupport)
     (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
diff --git a/pkgs/by-name/ad/adaptivecpp/tests.nix b/pkgs/by-name/ad/adaptivecpp/tests.nix
index 68a2d41b58ab..4e9b6f708b57 100644
--- a/pkgs/by-name/ad/adaptivecpp/tests.nix
+++ b/pkgs/by-name/ad/adaptivecpp/tests.nix
@@ -12,6 +12,7 @@
   onetbb,
   cmake,
   boost,
+  numactl,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "${adaptivecpp.pname}-tests";
@@ -24,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     onetbb
   ];
-  buildInputs = [ boost ];
+  buildInputs = [
+    boost
+    numactl
+  ];
 
   sourceRoot = "${adaptivecpp.src.name}/tests";
 
