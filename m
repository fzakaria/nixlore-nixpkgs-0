From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasmedge: modernize
Date: Mon, 24 Aug 2026 19:22:07 +0000
Message-ID: <556171.patch.76438613ddbe@nixpkgs.nixlore.dev>
In-Reply-To: <556171@nixpkgs.nixlore.dev>
References: <556171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556171/commits/76438613ddbec598975d11dcd8041b76af79ea59
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmedge/package.nix | 51 +++++++++++++---------------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
index 07af099d8049..966fb888762c 100644
--- a/pkgs/by-name/wa/wasmedge/package.nix
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -1,26 +1,18 @@
 {
   lib,
-  fetchFromGitHub,
-  fetchpatch,
-  llvmPackages_19,
   boost,
   cmake,
-  spdlog,
-  libxml2,
+  fetchFromGitHub,
+  fetchpatch,
   libffi,
+  libxml2,
+  llvmPackages,
+  spdlog,
   testers,
+  nix-update-script,
 }:
 
 let
-  # The supported version is found in the changelog, the documentation does indicate a minimum version but not a maximum.
-  # The project is also using a `flake.nix` so we can retrieve the used llvm version with:
-  #
-  # ```shell
-  # nix eval --inputs-from .# nixpkgs#llvmPackages.libllvm.version
-  # ```
-  #
-  # > Where `.#` is the flake path were the repo `wasmedge` was cloned at the expected version.
-  llvmPackages = llvmPackages_19;
   stdenv = llvmPackages.stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -30,10 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "WasmEdge";
     repo = "WasmEdge";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-+Z9mhIoRc8iJoCPafbkX3lB9nQAysKB5gjLmq8AUk/I=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # fmt 12.2's uint128 fallback does not support unary complement. PR #4936
     # was merged into WasmEdge's main development history on June 5, but the
@@ -48,21 +43,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    llvmPackages.lld
+    llvmPackages.bintools
   ];
 
   buildInputs = [
     boost
-    spdlog
-    llvmPackages.llvm
-    libxml2
     libffi
+    libxml2
+    llvmPackages.lld
+    llvmPackages.llvm
+    spdlog
   ];
 
-  cmakeFlags = [
-    "-DWASMEDGE_BUILD_TESTS=OFF" # Tests are downloaded using git
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DWASMEDGE_FORCE_DISABLE_LTO=ON"
   ];
 
@@ -70,16 +63,20 @@ stdenv.mkDerivation (finalAttrs: {
     echo -n $version > VERSION
   '';
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {
     homepage = "https://wasmedge.org/";
-    license = lib.licenses.asl20;
     description = "Lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
+    changelog = "https://github.com/WasmEdge/WasmEdge/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
