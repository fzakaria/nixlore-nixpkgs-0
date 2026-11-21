From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli, goose-desktop: 1.55.0 -> 1.60.2
Date: Sat, 21 Nov 2026 14:48:42 +0000
Message-ID: <591349.patch.90a0b96ce066@nixpkgs.nixlore.dev>
In-Reply-To: <591349@nixpkgs.nixlore.dev>
References: <591349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591349/commits/90a0b96ce06642dd45205899da2c29931561e96d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/aaif-goose/goose/releases/tag/v1.60.2
Diff: https://github.com/aaif-goose/goose/compare/v1.55.0...v1.60.2
---
 pkgs/by-name/go/goose-cli/fetchers.nix    | 21 ---------------------
 pkgs/by-name/go/goose-cli/librusty_v8.nix | 11 -----------
 pkgs/by-name/go/goose-cli/package.nix     | 15 ++++-----------
 pkgs/by-name/go/goose-desktop/package.nix |  2 +-
 4 files changed, 5 insertions(+), 44 deletions(-)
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
index 5e3a935311b4..1de65717fb1a 100644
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
+  version = "1.60.2";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OoRbVAzo7oVWFbdtRvHAoPCLjPXen89di7dewADXTI=";
+    hash = "sha256-gXk9tnTp9vfL1/9BEJ7TYBZdemAnoc039pMzabRqxhU=";
   };
 
-  cargoHash = "sha256-BYmBp4Pb5t331Tu0HGAtIGtl3fheS/s5lcmlZcY71HM=";
+  cargoHash = "sha256-vqKRl4qxlHDEqe652BPtfnWvsee/X0rwaFcuY9AoA7Q=";
 
   cargoBuildFlags = [
     "--bin"
@@ -71,10 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 
-  env = {
-    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
-    RUSTY_V8_ARCHIVE = librusty_v8;
-  };
+  env.LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
 
   postFixup = ''
     wrapProgram $out/bin/goose \
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index cf58ecbeb20e..ba83608686a1 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-zdWZTQ4l0ULsCDBIosAV/pBe5zFTYjLrTcNFq30C3F8=";
+    hash = "sha256-S2dKhUPfXcxqP79OMbgLw7vEutDSxp0K0eC3MX3fcZA=";
   };
 
   strictDeps = true;
