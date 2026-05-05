From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wasmer: 5.0.4 -> 6.0.1
Date: Tue, 05 May 2026 01:50:02 +0000
Message-ID: <516705.patch.989409adced9@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705/commits/989409adced98795c1d2e48a381f3374c6694f77
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmer/package.nix | 48 ++++++++++++++++--------------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index e3bcc19b4a47..e43814a9c830 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -1,28 +1,37 @@
 {
   lib,
-  rustPlatform,
+  stdenv,
   fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  rustc,
   llvmPackages_18,
   libffi,
   libxml2,
-  withLLVM ? true,
-  withSinglepass ? true,
+  withLLVM ?
+    stdenv.hostPlatform.isLinux || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64),
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+stdenv.mkDerivation  (finalAttrs: {
   pname = "wasmer";
-  version = "5.0.4";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = "wasmer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rP0qvSb9PxsTMAq0hpB+zdSTHvridyCVdukLUYxdao8=";
+    hash = "sha256-nw/4hcEDkAabcpatVBRozxvVLzYOKbj3ylrGeQtNzMQ=";
   };
 
-  cargoHash = "sha256-Fympp2A04viibo4U79FiBSJIeGDUWS34OOwebCks6S0=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-Nui8KxDk4+sqcmzeoZ6hGRb9Ux71+Nckz8seqq07cdE=";
+  };
 
   nativeBuildInputs = [
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
   ];
 
@@ -32,25 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxml2
   ];
 
-  # check references to `compiler_features` in Makefile on update
-  buildFeatures = [
-    "cranelift"
-    "wasmer-artifact-create"
-    "static-artifact-create"
-    "wasmer-artifact-load"
-    "static-artifact-load"
-  ]
-  ++ lib.optional withLLVM "llvm"
-  ++ lib.optional withSinglepass "singlepass";
+  makeFlags = [
+    "WASMER_INSTALL_PREFIX=${placeholder "out"}"
+    "DESTDIR=${placeholder "out"}"
+  ];
 
-  cargoBuildFlags = [
-    "--manifest-path"
-    "lib/cli/Cargo.toml"
-    "--bin"
-    "wasmer"
+  buildFlags = [
+    "ENABLE_LLVM=${if withLLVM then "1" else "0"}"
   ];
 
-  env.LLVM_SYS_180_PREFIX = lib.optionalString withLLVM llvmPackages_18.llvm.dev;
+  env = lib.optionalAttrs withLLVM {
+    LLVM_SYS_180_PREFIX = llvmPackages_18.llvm.dev;
+  };
 
   # Tests are failing due to `Cannot allocate memory` and other reasons
   doCheck = false;
