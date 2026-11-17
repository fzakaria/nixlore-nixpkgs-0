From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli, goose-desktop: 1.55.0 -> 1.59.2
Date: Tue, 17 Nov 2026 10:24:25 +0000
Message-ID: <589446.patch.f3a94fbc0bfc@nixpkgs.nixlore.dev>
In-Reply-To: <589446@nixpkgs.nixlore.dev>
References: <589446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589446/commits/f3a94fbc0bfc8bc469771105182ff9427845502e
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goose-cli: src hash and cargoHash updated for the new release.

1.56.0 replaced the vendored PCTX/v8 code-mode runtime with the Boa
JavaScript engine, so the `v8` and `pctx_*` crates are gone from
Cargo.lock. Therefore, here we drop the librusty_v8 package argument and
everything related.

goose-desktop: the version and src are inherited from goose-cli, so
only the pnpmDeps hash is updated.

Closes https://github.com/NixOS/nixpkgs/pull/578652
Assisted-by: Goose + Claude Sonnet 5.5
Co-authored-by: asiantuntija <8327991+asiantuntija@users.noreply.github.com>
---
 pkgs/by-name/go/goose-cli/fetchers.nix    | 21 ---------------------
 pkgs/by-name/go/goose-cli/librusty_v8.nix | 11 -----------
 pkgs/by-name/go/goose-cli/package.nix     | 11 +++--------
 pkgs/by-name/go/goose-desktop/package.nix |  2 +-
 4 files changed, 4 insertions(+), 41 deletions(-)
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
index 5e3a935311b4..c7048e265772 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  callPackage,
   fetchFromGitHub,
   rustPlatform,
   aws-lc,
@@ -18,9 +17,6 @@
   nix-update-script,
   llvmPackages,
   makeWrapper,
-  librusty_v8 ? callPackage ./librusty_v8.nix {
-    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
-  },
 
   # Extension(s) Dependencies
   python3,
@@ -37,16 +33,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.55.0";
+  version = "1.59.2";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OoRbVAzo7oVWFbdtRvHAoPCLjPXen89di7dewADXTI=";
+    hash = "sha256-CacWGZMgmV1K2/FImZCVP3bs9svK8DVaU9nekm7VEg4=";
   };
 
-  cargoHash = "sha256-BYmBp4Pb5t331Tu0HGAtIGtl3fheS/s5lcmlZcY71HM=";
+  cargoHash = "sha256-DdSR+Iy4DodOREvnZfB6+F5WYv7FLv8IdZom215Tmco=";
 
   cargoBuildFlags = [
     "--bin"
@@ -73,7 +69,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
-    RUSTY_V8_ARCHIVE = librusty_v8;
   };
 
   postFixup = ''
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index cf58ecbeb20e..485567271fa6 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-zdWZTQ4l0ULsCDBIosAV/pBe5zFTYjLrTcNFq30C3F8=";
+    hash = "sha256-8HHnAdE5A1W/yoSMoJXAKDtqDpQvH8YmCc5CRAoLrjc=";
   };
 
   strictDeps = true;
