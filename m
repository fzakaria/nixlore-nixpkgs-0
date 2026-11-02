From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] anki, anki-sync-server: build with Rust 1.97
Date: Mon, 02 Nov 2026 21:55:30 +0000
Message-ID: <582429.patch.e1761dee4587@nixpkgs.nixlore.dev>
In-Reply-To: <582429@nixpkgs.nixlore.dev>
References: <582429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582429/commits/e1761dee4587088290c0986a99d748e337b54473
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anki 26.09 requires Rust 1.97 (see rust-toolchain.toml), but the default
rustc on release-26.05 is 1.95.
---
 pkgs/by-name/an/anki-sync-server/package.nix | 5 +++--
 pkgs/by-name/an/anki/package.nix             | 6 ++++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/anki-sync-server/package.nix b/pkgs/by-name/an/anki-sync-server/package.nix
index 826ff0c21135..9c686386aac3 100644
--- a/pkgs/by-name/an/anki-sync-server/package.nix
+++ b/pkgs/by-name/an/anki-sync-server/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_97,
   anki,
 
   openssl,
@@ -8,7 +8,8 @@
   buildPackages,
 }:
 
-rustPlatform.buildRustPackage {
+# Upstream requires Rust 1.97
+rustPackages_1_97.rustPlatform.buildRustPackage {
   pname = "anki-sync-server";
   inherit (anki)
     version
diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 53a9088f4378..f04c85a32eb0 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -3,7 +3,6 @@
   stdenv,
 
   writableTmpDirAsHomeHook,
-  cargo,
   fetchFromGitHub,
   installShellFiles,
   lame,
@@ -18,7 +17,7 @@
   python3Packages,
   qt6,
   rsync,
-  rustPlatform,
+  rustPackages_1_97,
   uv,
   writeShellScriptBin,
   yarn,
@@ -35,6 +34,8 @@
 
 let
   yarn-berry = yarn-berry_4;
+  # Upstream requires Rust 1.97
+  inherit (rustPackages_1_97) cargo rustc rustPlatform;
 
   pname = "anki";
   version = "26.09.3";
@@ -171,6 +172,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     uv
     cargo
+    rustc
     installShellFiles
     jq
     ninja
