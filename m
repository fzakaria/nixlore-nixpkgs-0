From: "Alexey Abel" <dev@abelonline>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ente-web: 1.3.61 -> 1.3.64
Date: Mon, 05 Oct 2026 15:05:44 +0000
Message-ID: <570543.patch.1045b8d803fb@nixpkgs.nixlore.dev>
In-Reply-To: <570543@nixpkgs.nixlore.dev>
References: <570543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570543/commits/1045b8d803fbb498f42e5bc3cf81ebd233ef4ef2
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream split the WASM bindings into per-application npm workspaces.
  Patch their build scripts to use nixpkgs' wasm-pack instead of the
  npm wrapper, which downloads its executable.
- The new Cast bindings rebuild Rust's standard library without WASM
  reference types for Chromecast compatibility. Supply matching Rust
  sources in the compiler's sysroot and vendor std's dependencies.
  Enable -Z build-std with the packaged stable toolchain.
- Merge std's dependencies through cargoDepsHook, keeping cargoDeps
  as a fixed-output derivation so nix-update can refresh its hash.

https://github.com/ente/ente/releases/tag/photos-v1.3.64

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/en/ente-web/package.nix | 53 +++++++++++++++++++++++-----
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index b45dbe3bd26f..eeeeee477541 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -8,6 +8,7 @@
   rustPlatform,
   rustc,
   sd,
+  symlinkJoin,
   wasm-bindgen-cli_0_2_125,
   wasm-pack,
   writeScript,
@@ -21,10 +22,24 @@
   enteMainUrl ? null,
   nixosTests,
 }:
-
+let
+  # Chromecast does not support WASM reference types. The cast module therefore
+  # rebuilds std with them disabled instead of using the precompiled library.
+  # wasm-pack expects the matching Rust sources in the compiler's sysroot.
+  rustcWithLibSrc = rustc.override {
+    sysroot = symlinkJoin {
+      name = "ente-web-rust-sysroot";
+      paths = [ rustc.unwrapped ];
+      postBuild = ''
+        mkdir -p $out/lib/rustlib/src/rust
+        ln -s ${rustPlatform.rustLibSrc} $out/lib/rustlib/src/rust/library
+      '';
+    };
+  };
+in
 buildNpmPackage (finalAttrs: {
   pname = "ente-web-${enteApp}";
-  version = "1.3.61";
+  version = "1.3.64";
 
   src = fetchFromGitHub {
     owner = "ente";
@@ -35,7 +50,7 @@ buildNpmPackage (finalAttrs: {
     ];
     tag = "photos-v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZLcjrauIdQdLCbMafYVpJVhc13DE7XBOt5awiQmnBnk=";
+    hash = "sha256-lIu5WX2MmR5SZMBdMlzbi/VT8z56gjM23P+V01yTRQI=";
   };
   sourceRoot = "${finalAttrs.src.name}/web";
 
@@ -47,17 +62,32 @@ buildNpmPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-NMqkShAHqCcx25rlmWyvoZf/BqeIgzwWZT4Pzhajfr0=";
+    hash = "sha256-ywaefA3BETnoUBZIQ2CYRk+de3b1dF5I9P8cb6ycXg4=";
   };
   cargoRoot = "../rust";
 
-  npmDepsHash = "sha256-7kE2tT7/vfJIoAbg3up+Uao2+fmP6ccr+bYNFXxU174=";
+  # Rebuilding std needs crates beyond the application's Cargo.lock.
+  # Add Rust's vendored crates here so the build can run offline, while leaving
+  # cargoDeps as a fixed-output derivation whose hash nix-update can refresh.
+  cargoDepsHook = ''
+    cargoDeps=${
+      symlinkJoin {
+        name = "${finalAttrs.pname}-cargo-deps-with-std";
+        paths = [ finalAttrs.cargoDeps ];
+        postBuild = ''
+          cp -rsn ${rustPlatform.rustVendorSrc}/* $out/source-registry-0/
+        '';
+      }
+    }
+  '';
+
+  npmDepsHash = "sha256-kSD9W/igqw6G2u6GbZZEUs3hyMownt/zlbPCc0EW+/g=";
 
   nativeBuildInputs = [
     binaryen
     cargo
     rustPlatform.cargoSetupHook
-    rustc
+    rustcWithLibSrc
     rustc.llvmPackages.lld
     nodejs
     wasm-bindgen-cli_0_2_125
@@ -65,7 +95,12 @@ buildNpmPackage (finalAttrs: {
   ];
 
   # See: https://github.com/ente/ente/blob/main/web/apps/photos/.env
-  env = extraBuildEnv;
+  env = {
+    # Allow -Z build-std and std's unstable features with the stable Rust toolchain,
+    # so we do not need upstream's pinned nightly toolchain.
+    RUSTC_BOOTSTRAP = "1";
+  }
+  // extraBuildEnv;
 
   postPatch =
     # The Rust workspace lives in `../rust`, outside the `web` sourceRoot, so it
@@ -78,7 +113,7 @@ buildNpmPackage (finalAttrs: {
     # just a wrapper that tries to download the actual binary
     + ''
       substituteInPlace \
-        packages/wasm/package.json \
+        $(grep -lF 'wasm-pack ' packages/wasm/*/package.json) \
         --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
     ''
     # Replace hardcoded links pointing to the public ente instance so that
@@ -137,7 +172,7 @@ buildNpmPackage (finalAttrs: {
       echo "Updated to version $new_version, checking wasm-bindgen..."
 
       # Fetch Cargo.lock from GitHub instead of cloning repository
-      cargo_lock_url="https://raw.githubusercontent.com/ente-io/ente/photos-v$new_version/rust/Cargo.lock"
+      cargo_lock_url="https://raw.githubusercontent.com/ente/ente/photos-v$new_version/rust/Cargo.lock"
 
       wasm_bindgen_version=$(curl -s "$cargo_lock_url" | tr -d '\r' | grep -A1 '^name = "wasm-bindgen"$' | grep -oP 'version = "\K[^"]+' | head -n1)
 
