From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rauthy: simplify package
Date: Mon, 13 Apr 2026 10:31:04 +0000
Message-ID: <509512.patch.d1b99668b1a4@nixpkgs.nixlore.dev>
In-Reply-To: <509512@nixpkgs.nixlore.dev>
References: <509512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509512/commits/d1b99668b1a4509e7183a408c24bd5d194629400
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 ...e-files-inside-the-current-directory.patch |  15 ---
 pkgs/by-name/ra/rauthy/package.nix            | 115 +++++-------------
 2 files changed, 29 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch

diff --git a/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch b/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch
deleted file mode 100644
index d733e58a7613..000000000000
--- a/pkgs/by-name/ra/rauthy/0001-build-svelte-files-inside-the-current-directory.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/frontend/svelte.config.js b/frontend/svelte.config.js
-index 397fe4d4..3a08f7a2 100644
---- a/frontend/svelte.config.js
-+++ b/frontend/svelte.config.js
-@@ -12,8 +12,8 @@ const config = {
-         },
-         adapter: adapter({
-             fallback: null,
--            pages: '../templates/html',
--            assets: '../static/v1',
-+            pages: 'dist/templates/html',
-+            assets: 'dist/static/v1',
-             precompress: true,
-             strict: true,
-         }),
diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
index 0d154575efe4..83cf68bd68be 100644
--- a/pkgs/by-name/ra/rauthy/package.nix
+++ b/pkgs/by-name/ra/rauthy/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   fetchFromGitHub,
+  fetchNpmDeps,
   rustPlatform,
-  buildNpmPackage,
+  npmHooks,
+  nodejs,
   nix-update-script,
-  writableTmpDirAsHomeHook,
-  pkg-config,
   perl,
   wasm-pack,
   wasm-bindgen-cli_0_2_108,
@@ -13,110 +13,53 @@
   lld,
   rust-jemalloc-sys-unprefixed,
 }:
-let
-  version = "0.34.3";
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rauthy";
+  version = "0.34.3";
 
   src = fetchFromGitHub {
     owner = "sebadob";
     repo = "rauthy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ey6y/EGmz/80s0nbxsk6li9KCJV5IAtBp5QqAj7a6R0=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit src pname version;
-    hash = "sha256-mkIHup/6aA9QDPlekhdZiXWryhetsJMxl3HAXsabACQ=";
-  };
-
-  # Wasm modules are needed to build the frontend and are part of the main Rust repo.
-  #
-  # We use rustPlatform.buildRustPackage to get the correct environment for wasm-pack.
-  # Since the "wasm-modules" crate has no binary output, cargoInstallPostBuildHook fails,
-  # so we disable the cargo install phase.
-  wasmModules = rustPlatform.buildRustPackage {
-    inherit version src cargoDeps;
-    pname = "${pname}-wasm-modules";
-
-    nativeBuildInputs = [
-      writableTmpDirAsHomeHook
-      wasm-pack
-      wasm-bindgen-cli_0_2_108
-      binaryen
-      lld
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      mkdir -p $out/wasm
-      cd src/wasm-modules
-
-      wasm-pack -v build --out-dir $out/wasm/spow --no-pack --out-name spow --features spow
-      wasm-pack -v build --out-dir $out/wasm/md --no-pack --out-name md --features md
-
-      runHook postBuild
-    '';
-
-    dontCargoInstall = true;
-
-    # Skip checks here; they will run in the main package.
-    doCheck = false;
-  };
-
-  frontend = buildNpmPackage {
-    inherit version src;
-    pname = "${pname}-frontend";
-
-    sourceRoot = "${src.name}/frontend";
-
-    patches = [
-      ./0001-build-svelte-files-inside-the-current-directory.patch
-    ];
-
-    patchFlags = [
-      "-p2"
-    ];
-
-    npmDepsHash = "sha256-N/tFwQNWMudFtetIKfirXDvWH3CfRwjdpBcxkXZsVig=";
-
-    preBuild = ''
-      mkdir -p ./src/wasm/
-      cp -r ${wasmModules}/wasm/* ./src/wasm/
-    '';
-  };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    cargoDeps
-    ;
-
   nativeBuildInputs = [
-    pkg-config
+    binaryen
+    lld
+    nodejs
+    npmHooks.npmConfigHook
     perl
+    wasm-bindgen-cli_0_2_108
+    wasm-pack
   ];
 
   buildInputs = [ rust-jemalloc-sys-unprefixed ];
 
+  npmRoot = "frontend";
+
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/frontend";
+    hash = "sha256-N/tFwQNWMudFtetIKfirXDvWH3CfRwjdpBcxkXZsVig=";
+  };
+
+  cargoHash = "sha256-mkIHup/6aA9QDPlekhdZiXWryhetsJMxl3HAXsabACQ=";
+
   preBuild = ''
-    cp -r ${frontend}/lib/node_modules/frontend/dist/templates/html/ templates/html
-    cp -r ${frontend}/lib/node_modules/frontend/dist/static/ static
+    pushd src/wasm-modules
+    wasm-pack build -d ../../frontend/src/wasm/spow --no-pack --out-name spow --features spow
+    wasm-pack build -d ../../frontend/src/wasm/md --no-pack --out-name md --features md
+    popd
+    pushd "$npmRoot"
+    npm run build
+    popd
   '';
 
   # Tests fail and appear unmaintained upstream.
   doCheck = false;
 
   passthru = {
-    inherit frontend;
-
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage=frontend"
-      ];
-    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
