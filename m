From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goose-cli: 1.55.0 -> 1.56.0
Date: Sat, 24 Oct 2026 19:47:32 +0000
Message-ID: <578469.patch.28a1dca3a1f9@nixpkgs.nixlore.dev>
In-Reply-To: <578469@nixpkgs.nixlore.dev>
References: <578469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578469/commits/28a1dca3a1f94b6867456f5db5e6745732ddb21d
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaif-goose/goose/releases/tag/v1.56.0

goose replaced its V8-based code mode with the Boa JavaScript runtime
(aaif-goose/goose#12952), so the build no longer needs the prebuilt
librusty_v8 archive; drop it and its fetcher. goose-desktop takes its source
from goose-cli, so its pnpm hash moves with it.

Assisted-by: Claude Code (claude-opus-5-5)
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
index cdc96b5c4a38..28bbd601a147 100644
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
+  version = "1.56.0";
 
   src = fetchFromGitHub {
     owner = "aaif-goose";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2OoRbVAzo7oVWFbdtRvHAoPCLjPXen89di7dewADXTI=";
+    hash = "sha256-U05s2/qsny4tH3DtHnaC8mdWhpp5B5Nbe25+EiTuuUY=";
   };
 
-  cargoHash = "sha256-BYmBp4Pb5t331Tu0HGAtIGtl3fheS/s5lcmlZcY71HM=";
+  cargoHash = "sha256-dLmAD6CgZjke+cWsjAf+G0KhYW8BXO30gqmPNGmKHmE=";
 
   cargoBuildFlags = [
     "--bin"
@@ -65,7 +61,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
-    RUSTY_V8_ARCHIVE = librusty_v8;
   };
 
   postFixup = ''
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index cf58ecbeb20e..38cd2862b665 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-zdWZTQ4l0ULsCDBIosAV/pBe5zFTYjLrTcNFq30C3F8=";
+    hash = "sha256-B1Edui8m7OmI+LNJnoE74UpYDq456Yw0LH4wPOp7nSo=";
   };
 
   strictDeps = true;
