From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Sun, 01 Nov 2026 23:33:32 +0000
Message-ID: <581981.c6565553642@nixpkgs.nixlore.dev>
In-Reply-To: <581981@nixpkgs.nixlore.dev>
References: <581981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581981#issuecomment-6565553642
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a diff so that flags don't need to be wrangled manually. Went from 20m to 12-13. 
```diff
diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 704524ce7b..396f0d3e33 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  useMoldLinker,
+  makeRustPlatform,
   build,
   buildPythonPackage,
   cargo,
@@ -9,7 +11,6 @@
   pkg-config,
   pkgs, # zstd hidden by python3Packages.zstd
   pytestCheckHook,
-  pytest-codspeed ? null, # Not in Nixpkgs
   pytest-cov-stub,
   pytest-xdist,
   pytest-benchmark,
@@ -40,27 +41,32 @@
 }:
 
 let
+  stdenv' = if stdenv.hostPlatform.isLinux then useMoldLinker stdenv else stdenv;
+  rustPlatform' = makeRustPlatform {
+    inherit rustc cargo;
+    stdenv = stdenv';
+  };
 
   # Hide symbols to prevent accidental use
   rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
   jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
 in
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { stdenv = stdenv'; } (finalAttrs: {
   pname = "polars";
-  version = "1.42.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pola-rs";
     repo = "polars";
     tag = "py-${finalAttrs.version}";
-    hash = "sha256-xHO+3mgwKvRRQZiAnThwkKFDvfe3ehkifBPINi101Ws=";
+    hash = "sha256-ZC1jP88FbteIRTTsVbCemfqeuNBwpCt2S/8Lmx6mLKE=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
+  cargoDeps = rustPlatform'.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-EHtQ5BzG6EFJD7e8NMajqNEXlAU/QyyIFLil1irfaqo=";
+    hash = "sha256-P9KaMG0QMYjbkZOufvmCTAr9FMnWQw+PyC3LgwCM6fk=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ];
@@ -74,10 +80,10 @@
     cargo
     pkg-config
     cmake # libz-ng-sys
-    rustPlatform.cargoSetupHook
-    rustPlatform.cargoBuildHook
-    rustPlatform.cargoInstallHook
-    rustPlatform.maturinBuildHook
+    rustPlatform'.cargoSetupHook
+    rustPlatform'.cargoBuildHook
+    rustPlatform'.cargoInstallHook
+    rustPlatform'.maturinBuildHook
     rustc
   ];
 
```
