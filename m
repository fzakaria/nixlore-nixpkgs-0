From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biome: 2.5.15 -> 2.6.4
Date: Wed, 04 Nov 2026 07:58:13 +0000
Message-ID: <583036.patch.ca6d7eacb0da@nixpkgs.nixlore.dev>
In-Reply-To: <583036@nixpkgs.nixlore.dev>
References: <583036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583036/commits/ca6d7eacb0dab04e23d77f61d400fec7fd100ac7
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/bi/biome/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
index 1e91b819072d..3ef3b71747cd 100644
--- a/pkgs/by-name/bi/biome/package.nix
+++ b/pkgs/by-name/bi/biome/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "biome";
-  version = "2.5.15";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "biomejs";
     repo = "biome";
     rev = "@biomejs/biome@${finalAttrs.version}";
-    hash = "sha256-27I1d9cqC0oTMvfef4oYJViIx3QF+3b4WnZIx2gj5c4=";
+    hash = "sha256-/oaXa8UrmKFM431oWMQj1acCgwGwYBn9eTqzlr4xwYs=";
   };
 
-  cargoHash = "sha256-lC4IGhA6TXlmW0rbMvtnFE6R8SH8sI5uHWsS3t48ruQ=";
+  cargoHash = "sha256-U7sufX7qaMZLkq64ct8rgD8O7p5JokCOhnImhzg77GY=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -32,6 +32,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [ gitMinimal ];
 
+  # tests spin up a local HTTP server on 127.0.0.1
+  __darwinAllowLocalNetworking = true;
+
   cargoBuildFlags = [ "-p=biome_cli" ];
   cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
     "--"
@@ -65,6 +68,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preCheck = ''
+    # cargo test builds the lib, bin and integration test targets with fat LTO
+    # in parallel, each taking ~8-10G of RAM, which OOMs builders with 32G
+    export NIX_BUILD_CORES=$(( NIX_BUILD_CORES > 2 ? 2 : NIX_BUILD_CORES ))
+
+    # without a usable cache dir biome falls back to $TMPDIR (/build), and the
+    # snapshot redactor then mangles any "/build" in test output
+    export XDG_CACHE_HOME="$TMPDIR/xdg-cache"
+
     # tests assume git repository
     git init
 
