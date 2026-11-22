From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonshine: 0.18.0 -> 0.19.0
Date: Sun, 22 Nov 2026 14:55:49 +0000
Message-ID: <591756.patch.c534c6ca5828@nixpkgs.nixlore.dev>
In-Reply-To: <591756@nixpkgs.nixlore.dev>
References: <591756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591756/commits/c534c6ca58280ae90be3430130366fb730c9be7f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgaiser/moonshine/compare/v0.18.0...v0.19.0

Changelog: https://github.com/hgaiser/moonshine/releases/tag/v0.19.0
---
 pkgs/by-name/mo/moonshine/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
index e4905eb22f64..079357dceccf 100644
--- a/pkgs/by-name/mo/moonshine/package.nix
+++ b/pkgs/by-name/mo/moonshine/package.nix
@@ -1,5 +1,6 @@
 {
   _experimental-update-script-combinators,
+  bash,
   cmake,
   fetchFromGitHub,
   pkg-config,
@@ -36,18 +37,18 @@ let
 
   ferriscope-wsi = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "ferriscope-wsi";
-    version = "0.1.0";
+    version = "0.2.2";
 
     src = fetchFromGitHub {
       owner = "hgaiser";
       repo = "ferriscope";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-JvJgK9Gh9Poq201M5cGST+W8CNuWayynBBtd6b31TXE=";
+      hash = "sha256-f0yhxc3kNgnx2Iklrb+vNoGXS3WIzJEyOkxQjkAQ1Qw=";
     };
 
     __structuredAttrs = true;
 
-    cargoHash = "sha256-gRBSukYIqCxwX8VVLLciHILctbQg7Og8Tw4PZYveT2Q=";
+    cargoHash = "sha256-hAE3eEX59c0l+nWwhsAXtLFlkqcBCvvJFS+6Bk7aLMs=";
 
     nativeBuildInputs = [
       pkg-config
@@ -92,18 +93,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moonshine";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "hgaiser";
     repo = "moonshine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bg32tFTJCNkihOvTEOsVyUt91OgEAAmL+IpRptTasNk=";
+    hash = "sha256-9nHJpSQg/yK9RgTSnxPPpKcIYzAZONTMyD9DNpPbKZw=";
   };
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-hLjJMtEtmCEtZxDSu9TpETtoYMZiQ6yutAaK5k1RpLQ=";
+  cargoHash = "sha256-hcx6XWb86rwT+aFCEr1r8ynJtYRbRTi0A8EYBAqP0ho=";
 
   cargoBuildFlags = [
     "-p"
@@ -118,6 +119,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     aws-lc
+    bash
     libevdev
     libgbm
     libopus
@@ -143,6 +145,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
+    install -Dm755 dist/moonshine-gamescope "$out/bin/moonshine-gamescope"
+
     install -Dm644 -t "$out/share/vulkan/implicit_layer.d" \
       "${ferriscope-wsi}/share/vulkan/implicit_layer.d/VkLayer_FERRISCOPE_wsi.${wsiArch}.json"
 
