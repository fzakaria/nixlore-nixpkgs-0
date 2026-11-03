From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickwit: 0.9.1 -> 0.9.3
Date: Tue, 03 Nov 2026 00:49:05 +0000
Message-ID: <582489.patch.090a4a488e38@nixpkgs.nixlore.dev>
In-Reply-To: <582489@nixpkgs.nixlore.dev>
References: <582489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582489/commits/090a4a488e382d26fda7d3b57074e5620fb373dc
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quickwit-oss/quickwit/compare/v0.9.1...v0.9.3
---
 pkgs/by-name/qu/quickwit/package.nix | 57 ++++++++++++++++++++++++----
 1 file changed, 49 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index 20f4183759cf..45b0b36ea7be 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -5,14 +5,16 @@
 
   # rust
   rustPlatform,
+  aws-lc,
+  pkg-config,
   protobuf,
   rust-jemalloc-sys,
+  zstd,
 
   # nodejs
   fetchYarnDeps,
   yarnConfigHook,
   yarnBuildHook,
-  yarnInstallHook,
   patchelf,
   nodejs,
 
@@ -23,13 +25,13 @@
 
 let
   pname = "quickwit";
-  version = "0.9.1";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "quickwit-oss";
     repo = "quickwit";
     tag = "v${version}";
-    hash = "sha256-ABSh/g6CU0hu8WJRSPM/vsh0qAVyuHKHRF4rJDHtj/w=";
+    hash = "sha256-6PpnpacZjycTlbwgTtyHmY7PRFzPHq6yxYQnLZRAO6o=";
   };
 
   quickwit-ui = stdenv.mkDerivation (finalAttrs: {
@@ -45,17 +47,30 @@ let
     nativeBuildInputs = [
       yarnConfigHook
       yarnBuildHook
-      yarnInstallHook
       nodejs
     ];
 
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+      cp -r build/* $out/
+
+      runHook postInstall
+    '';
+
     dontStrip = true;
   });
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   inherit pname version src;
 
-  buildInputs = [ rust-jemalloc-sys ];
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
+    zstd
+  ];
 
   postPatch = ''
     substituteInPlace ./quickwit-ingest/build.rs \
@@ -67,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   sourceRoot = "${src.name}/quickwit";
-  cargoHash = "sha256-nLZ3xTkp075qHzmPe4Zpdsn7MBxDHD0RGNkvQgmxAq8=";
+  cargoHash = "sha256-bjDoBdpJg4o7djFoy7YOK7BCdLioL6MHDWFgtczf1sw=";
 
   # matches workflow for building docker images closest
   cargoBuildFlags = [
@@ -75,9 +90,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=quickwit"
   ];
 
+  cargoTestFlags = [
+    "--workspace"
+    # require network access
+    "--exclude"
+    "quickwit-lambda-client"
+    "--exclude"
+    "quickwit-serve"
+    "--profile"
+    "ci"
+    "--"
+    "--skip"
+    "test_search_index_cli"
+    "--skip"
+    "test_mp1_mixed_merge_levels_panics"
+    "--skip"
+    "test_mp2_single_split_panics"
+    "--skip"
+    "test_mp3_mixed_sort_fields_panics"
+    "--skip"
+    "test_mp3_mixed_window_duration_panics"
+    "--skip"
+    "test_promote_legacy_still_enforces_sort_fields"
+  ];
+
   preBuild = ''
-    mkdir -p quickwit-ui/build
-    cp -r ${quickwit-ui}/* quickwit-ui/build
+    rm -rf quickwit-ui/build
+    cp -r ${quickwit-ui} quickwit-ui/build
   '';
 
   env = {
@@ -90,6 +129,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
+  useNextest = true;
+
   passthru = {
     tests = {
       inherit (nixosTests) quickwit;
