From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: use mold over ld.gold
Date: Tue, 01 Dec 2026 17:34:25 +0000
Message-ID: <595943.c7319512682@nixpkgs.nixlore.dev>
In-Reply-To: <595943@nixpkgs.nixlore.dev>
References: <595943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595943#issuecomment-7319512682
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it with Mold and it started fine. I didn't try playing at all, but the menu loaded. 
```patch
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 5bd1c79625..f403c9c7b2 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -1,11 +1,14 @@
 {
   lib,
-  rustPlatform,
   fetchFromGitLab,
+  makeRustPlatform,
+  stdenvAdapters,
   pkg-config,
   stdenv,
   zstd,
   sqlite,
+  rustc,
+  cargo,
 
   # Linux-only
   vulkan-loader,
@@ -33,6 +36,12 @@ let
   version = "0.18.0";
   timestamp = "1769191511";
   rev = "1d12f35edd6cdbfc1fb921c167cdd7beeeffe248";
+
+  stdenv' = stdenvAdapters.useMoldLinker stdenv;
+  rustPlatform = makeRustPlatform {
+    stdenv = stdenv';
+    inherit rustc cargo;
+  };
 in
 rustPlatform.buildRustPackage {
   pname = "veloren";
@@ -69,18 +78,15 @@ rustPlatform.buildRustPackage {
 
     # Fix assets path
     substituteAllInPlace common/assets/src/lib.rs
-
-    # Do not use mold, it produces broken binaries
-    substituteInPlace .cargo/config.toml --replace-fail mold gold
   '';
 
   nativeBuildInputs = [
     pkg-config
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals stdenv'.hostPlatform.isLinux [
     autoPatchelfHook
   ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  ++ lib.optionals stdenv'.hostPlatform.isDarwin [
     desktopToDarwinBundle
   ];
 
@@ -89,12 +95,12 @@ rustPlatform.buildRustPackage {
     zstd
     sqlite
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
+  ++ lib.optionals stdenv'.hostPlatform.isLinux [
     alsa-lib
     udev
     libxcb
     libxkbcommon
-    stdenv.cc.cc # libgcc_s.so.1
+    stdenv'.cc.cc # libgcc_s.so.1
   ];
 
   buildNoDefaultFeatures = true;
@@ -118,7 +124,7 @@ rustPlatform.buildRustPackage {
   # Some tests require internet access
   doCheck = false;
 
-  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+  appendRunpaths = lib.optionals stdenv'.hostPlatform.isLinux [
     (lib.makeLibraryPath (
       [
         libx11
@@ -128,7 +134,7 @@ rustPlatform.buildRustPackage {
         libxkbcommon
         vulkan-loader
       ]
-      ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform wayland) [
+      ++ lib.optionals (lib.meta.availableOn stdenv'.hostPlatform wayland) [
         wayland
       ]
     ))
```
