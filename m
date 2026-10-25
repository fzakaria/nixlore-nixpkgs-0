From: "asiantuntija" <8327991+asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goose-cli: 1.55.0 -> 1.57.0
Date: Sun, 25 Oct 2026 07:34:57 +0000
Message-ID: <578652.patch.2d713d0bd493@nixpkgs.nixlore.dev>
In-Reply-To: <578652@nixpkgs.nixlore.dev>
References: <578652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578652/commits/2d713d0bd49345ca06a5f5b82c59945b48b30795
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaif-goose/goose/releases/tag/v1.57.0

src hash and cargoHash updated for the new release.

1.56.0 replaced the vendored PCTX/v8 code-mode runtime with the Boa
JavaScript engine, so the `v8` and `pctx_*` crates are gone from
Cargo.lock. Drop the librusty_v8 package argument and RUSTY_V8_ARCHIVE,
and remove librusty_v8.nix and fetchers.nix, which are left
unreferenced by that: they fetched a prebuilt librusty_v8 static
archive, a binaryNativeCode download that had to be re-pinned with
three platform hashes on every upstream v8 bump. Packages that still
need v8 (codex, brioche, mistral-vibe) keep their own private copy of
the fetcher, so nothing else is affected.

`cmake` stays: it is still required by aws-lc-sys, llama-cpp-sys-2 and
zstd-sys.

Assisted-by: goose (Qwen3.8 Flash Next)
---
 pkgs/by-name/go/goose-cli/fetchers.nix    | 21 ---------------------
 pkgs/by-name/go/goose-cli/librusty_v8.nix | 11 -----------
 pkgs/by-name/go/goose-cli/package.nix     | 11 +++--------
 3 files changed, 3 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/go/goose-cli/fetchers.nix
 delete mode 100644 pkgs/by-name/go/goose-cli/librusty_v8.nix

diff --git a/pkgs/by-name/go/goose-cli/fetchers.nix b/pkgs/by-name/go/goose-cli/fetchers.nix
deleted file mode 100644
index 5fa6745ed073..000000000000
--- a/pkgs/by-name/go/goose-cli/fetchers.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# not a stable interface, do not reference outside the goose-cli package but make a
-# copy if you need
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-{
-  fetchLibrustyV8 =
-    args:
-    fetchurl {
-      name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
-      sha256 = args.shas.${stdenv.hostPlatform.system};
-      meta = {
-        inherit (args) version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-}
diff --git a/pkgs/by-name/go/goose-cli/librusty_v8.nix b/pkgs/by-name/go/goose-cli/librusty_v8.nix
deleted file mode 100644
index 0baf70969fb7..000000000000
--- a/pkgs/by-name/go/goose-cli/librusty_v8.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-# auto-generated file -- DO NOT EDIT!
-{ fetchLibrustyV8 }:
-
-fetchLibrustyV8 {
-  version = "145.0.0"; # From source's Cargo.lock
-  shas = {
-    x86_64-linux = "sha256-chV1PAx40UH3Ute5k3lLrgfhih39Rm3KqE+mTna6ysE=";
-    aarch64-linux = "sha256-4IivYskhUSsMLZY97+g23UtUYh4p5jk7CzhMbMyqXyY=";
-    aarch64-darwin = "sha256-yHa1eydVCrfYGgrZANbzgmmf25p7ui1VMas2A7BhG6k=";
-  };
-}
diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index cdc96b5c4a38..2813f558bfed 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
   rustPlatform,
   cmake,
@@ -14,9 +13,6 @@
   nix-update-script,
   llvmPackages,
   makeWrapper,
-  librusty_v8 ? callPackage ./librusty_v8.nix {
-    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-  },
 
   # Extension(s) Dependencies
   python3,
@@ -33,16 +29,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.55.0";
+  version = "1.57.0";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OoRbVAzo7oVWFbdtRvHAoPCLjPXen89di7dewADXTI=";
+    hash = "sha256-hFW9gcuYFyyXOU/tB2v5WVNlX9arMG0Qs5qMb+KRmqw=";
   };
 
-  cargoHash = "sha256-BYmBp4Pb5t331Tu0HGAtIGtl3fheS/s5lcmlZcY71HM=";
+  cargoHash = "sha256-jVgT8mYFX0KHjcpmK6TbshElXkLpNKgZoZz1JXXi0mk=";
 
   cargoBuildFlags = [
     "--bin"
@@ -65,7 +61,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
-    RUSTY_V8_ARCHIVE = librusty_v8;
   };
 
   postFixup = ''
