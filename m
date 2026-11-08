From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lovely-injector: 0.9.0 -> 0.10.0, fix build, use finalAttrs, add maintainer
Date: Sun, 08 Nov 2026 21:22:39 +0000
Message-ID: <585122.patch.a3d92c9ee48e@nixpkgs.nixlore.dev>
In-Reply-To: <585122@nixpkgs.nixlore.dev>
References: <585122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585122/commits/a3d92c9ee48eaaebd00d1cfcd5fb4be8909de514
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ethangreen-dev/lovely-injector/releases/tag/v0.10.0
Diff: https://github.com/ethangreen-dev/lovely-injector/compare/v0.9.0...v0.10.0

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/lo/lovely-injector/package.nix | 34 +++++++++++++--------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
index af5cddf8d839..63248e33cee5 100644
--- a/pkgs/by-name/lo/lovely-injector/package.nix
+++ b/pkgs/by-name/lo/lovely-injector/package.nix
@@ -1,38 +1,43 @@
 {
+  lib,
   fetchFromGitHub,
   rustPlatform,
-  lib,
-  versionCheckHook,
-  writeShellScript,
+
   cmake,
+  pkg-config,
+
+  zstd,
 }:
-let
-  version = "0.9.0";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lovely-injector";
-  inherit version;
+  version = "0.10.0";
+
   src = fetchFromGitHub {
     owner = "ethangreen-dev";
     repo = "lovely-injector";
-    tag = "v${version}";
-    hash = "sha256-TzBxyIf7MjzsdFaJLBp2dXWNj5sOXyoMifaaztNIOog=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KHpBla3B6JoC8cPue1cG2EosTH4hs7idlTdh/e1BIX0=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-4ECH8E/GuV2NYvvjSkanmj4gPIahY40HlCrhR2aFJ5M=";
+  cargoHash = "sha256-W9P7bdPSHpSUeCshr7ZXPFI8fh4c7uq+K2DsWBFiSfU=";
   cargoBuildFlags = [
     "--package"
     "lovely-unix"
   ];
+
   # no tests
   doCheck = false;
   # lovely-injector depends on nightly rust features
   env.RUSTC_BOOTSTRAP = 1;
+
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
+  buildInputs = [ zstd ];
+
   meta = {
     description = "Runtime lua injector for games built with LÖVE";
     longDescription = ''
@@ -43,7 +48,10 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.mit;
     homepage = "https://github.com/ethangreen-dev/lovely-injector";
     downloadPage = "https://github.com/ethangreen-dev/lovely-injector/releases";
-    maintainers = [ lib.maintainers.antipatico ];
+    maintainers = with lib.maintainers; [
+      antipatico
+      ryand56
+    ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
