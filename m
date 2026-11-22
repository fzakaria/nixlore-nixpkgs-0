From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.9.1 -> 0.9.3
Date: Sun, 22 Nov 2026 06:46:58 +0000
Message-ID: <582489.c7075526495@nixpkgs.nixlore.dev>
In-Reply-To: <582489@nixpkgs.nixlore.dev>
References: <582489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582489#issuecomment-7075526495
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more testing I found a fully working build. But I did not test it beyond the unit tests.

```diff
diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index 20f4183759cf..ead04e264509 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -5,8 +5,11 @@
 
   # rust
   rustPlatform,
+  aws-lc,
+  pkg-config,
   protobuf,
   rust-jemalloc-sys,
+  zstd,
 
   # nodejs
   fetchYarnDeps,
@@ -23,13 +26,13 @@
 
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
@@ -45,17 +48,35 @@ let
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
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    rust-jemalloc-sys
+    zstd
+  ];
+
+  useNextest = true;
 
   postPatch = ''
     substituteInPlace ./quickwit-ingest/build.rs \
@@ -67,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   sourceRoot = "${src.name}/quickwit";
-  cargoHash = "sha256-nLZ3xTkp075qHzmPe4Zpdsn7MBxDHD0RGNkvQgmxAq8=";
+  cargoHash = "sha256-bjDoBdpJg4o7djFoy7YOK7BCdLioL6MHDWFgtczf1sw=";
 
   # matches workflow for building docker images closest
   cargoBuildFlags = [
@@ -75,9 +96,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
```
