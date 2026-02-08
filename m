From: "Timon" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphite: 0-unstable-2026-01-27 -> 0-unstable-2026-03-13
Date: Sun, 08 Feb 2026 15:03:31 +0000
Message-ID: <488364.patch.ddc2300e739d@nixpkgs.nixlore.dev>
In-Reply-To: <488364@nixpkgs.nixlore.dev>
References: <488364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488364/commits/ddc2300e739d1175aaff39dd94a83fa5072a2a74
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphite/package.nix | 186 +++++++++++++--------------
 1 file changed, 86 insertions(+), 100 deletions(-)

diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index 3b8474431148..11cad3d79527 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -1,24 +1,23 @@
 {
   lib,
   stdenv,
-  rustPlatform,
   fetchFromGitHub,
   fetchurl,
   fetchzip,
+  rustPlatform,
   fetchNpmDeps,
-  symlinkJoin,
-  makeWrapper,
   rustc,
   cargo,
   npmHooks,
-  writableTmpDirAsHomeHook,
   lld,
+  pkg-config,
   binaryen,
   wasm-pack,
   cargo-about,
   nodejs,
-  pkg-config,
   wasm-bindgen-cli_0_2_100,
+  xz,
+  removeReferencesTo,
   cef-binary,
   wayland,
   openssl,
@@ -28,19 +27,20 @@
   libxcursor,
   libx11,
   libxcb,
+  nix-update-script,
 }:
 
 let
-  version = "0-unstable-2026-01-27";
-  rev = "84e9d8c192bdf49e88e2aefe422656f8f47b3a6a";
+  version = "0-unstable-2026-03-13";
+  rev = "eb30ee78bcf8971dc0098f07bdef1fef9d4a7e19";
 
-  srcHash = "sha256-Prqm6/ttmCxH99bqQC26qEyOuC3NlTw0kFADJvA4jbw=";
+  srcHash = "sha256-cQ6dLoFoNyiFFD/JVZ+U9kHrk2ZTcBxBCf8c3sMjCfQ=";
   shaderHash = "sha256-uc6FU0df5Xqp6YXEwODULhgUjSQvjRFGvdk+uFB7II0=";
-  cargoHash = "sha256-QvqvguS3KHJVGZJqpkRRZU7clVTfRJHkv6WygaAHOdM=";
-  npmHash = "sha256-TNoRGR4kWUmY0XDhpjWKudQ5e33gSl72YnXLx96NdLY=";
+  cargoHash = "sha256-GvKUZrrLYR2J4CnAbMs4TS6eOxSCq4AMecPGp6+008s=";
+  npmHash = "sha256-r9jfk/fs6mL9L/7heelamOKzlCEu23UWId0kX35mOgE=";
 
-  brandingRev = "f44aa2f362ae4fed8d634878b817a1d3948a7dcb";
-  brandingHash = "sha256-3w086pZTw6PUlEAYFGkGD8q+EMtuy23YqunxJTxCPLc=";
+  brandingRev = "8ae15dc9c51a3855475d8cab1d0f29d9d9bc622c";
+  brandingHash = "sha256-mHdwHK2lEeFQWNrjbusvRULEmm03dP+0JM5bnUgHcF8=";
 
   src = fetchFromGitHub {
     owner = "GraphiteEditor";
@@ -59,64 +59,6 @@ let
     hash = brandingHash;
   };
 
-  resources = stdenv.mkDerivation (finalAttrs: {
-    pname = "graphite-resources";
-    inherit version src;
-
-    cargoDeps = rustPlatform.fetchCargoVendor {
-      src = finalAttrs.src;
-      sourceRoot = finalAttrs.src.name;
-      hash = cargoHash;
-    };
-
-    npmDeps = fetchNpmDeps {
-      inherit (finalAttrs) pname version;
-      src = "${finalAttrs.src}/frontend";
-      hash = npmHash;
-    };
-
-    npmRoot = "frontend";
-    npmConfigScript = "setup";
-    makeCacheWritable = true;
-
-    nativeBuildInputs = [
-      rustPlatform.cargoSetupHook
-      rustc
-      cargo
-      npmHooks.npmConfigHook
-      lld
-      writableTmpDirAsHomeHook
-      binaryen
-      wasm-pack
-      nodejs
-      pkg-config
-      wasm-bindgen-cli_0_2_100
-      cargo-about
-      makeWrapper
-    ];
-
-    prePatch = ''
-      mkdir branding
-      cp -r ${branding}/* branding
-      cp $src/.branding branding/.branding
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-      pushd frontend
-      npm run native:build-production
-      popd
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r frontend/dist/* $out/
-      runHook postInstall
-    '';
-  });
-
   libraries = [
     stdenv.cc.cc.lib
     stdenv.cc.libc.out
@@ -129,59 +71,95 @@ let
     libxcb
     libx11
   ];
-  cef = cef-binary.overrideAttrs {
-    postFixup = ''
-      strip $out/Release/*.so*
-    '';
-  };
-  cefPath = symlinkJoin {
-    name = "cef-path";
-    paths = [
-      "${cef}/Release"
-      "${cef}/Resources"
-    ];
-    postBuild = ''
-      ln -s ${cef}/include $out/include
+  cefPath = cef-binary.overrideAttrs (finalAttrs: {
+    pname = "cef-path";
+    postInstall = ''
+      find $out -mindepth 1 -delete
+      strip ./Release/*.so*
+      mv ./Release/* $out/
+      find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
+      mv ./Resources/* $out/
+      mv ./include $out/
+
+      cat ./CREDITS.html | ${xz}/bin/xz -9 -e -c > $out/CREDITS.html.xz
+
       echo '${
         builtins.toJSON {
           type = "minimal";
-          name = builtins.baseNameOf cef.src.url;
+          name = builtins.baseNameOf finalAttrs.src.url;
           sha1 = "";
         }
       }' > $out/archive.json
     '';
-  };
+  });
 in
-rustPlatform.buildRustPackage {
+stdenv.mkDerivation (finalAttrs: {
   pname = "graphite";
-  inherit version src cargoHash;
+  inherit version src;
 
   nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    lld
     pkg-config
-    makeWrapper
+    npmHooks.npmConfigHook
+    binaryen
+    wasm-bindgen-cli_0_2_100
+    wasm-pack
+    nodejs
+    cargo-about
+    removeReferencesTo
   ];
 
   buildInputs = libraries;
 
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    src = finalAttrs.src;
+    hash = cargoHash;
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version;
+    src = "${finalAttrs.src}/frontend";
+    hash = npmHash;
+  };
+  npmRoot = "frontend";
+
+  postPatch = ''
+    mkdir branding
+    cp -r ${branding}/* branding
+    cp $src/.branding branding/.branding
+  '';
+
+  postConfigure = ''
+    # Prevent `package-installer.js` from trying to update npm dependencies
+    touch -r frontend/package-lock.json -d '+1 year' frontend/node_modules/.install-timestamp
+  '';
+
   env.CEF_PATH = cefPath;
   env.RASTER_NODES_SHADER_PATH = shaders;
-  env.EMBEDDED_RESOURCES = resources;
-  cargoBuildFlags = [
-    "-p"
-    "graphite-desktop"
-  ];
+  env.GRAPHITE_GIT_COMMIT_HASH = finalAttrs.src.rev;
 
-  postUnpack = ''
-    mkdir ./branding
-    cp -r ${branding}/* ./branding
+  buildPhase = ''
+    runHook preBuild
+    cargo run build desktop
+    runHook postBuild
   '';
 
-  postInstall = ''
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ./target/release/graphite $out/bin/
+
     mkdir -p $out/share/applications
     cp $src/desktop/assets/*.desktop $out/share/applications/
 
     mkdir -p $out/share/icons/hicolor/scalable/apps
     cp ${branding}/app-icons/graphite.svg $out/share/icons/hicolor/scalable/apps/art.graphite.Graphite.svg
+
+    runHook postInstall
   '';
 
   postFixup = ''
@@ -189,10 +167,18 @@ rustPlatform.buildRustPackage {
       --set-rpath "${lib.makeLibraryPath libraries}:${cefPath}" \
       --add-needed libGL.so \
       $out/bin/graphite
+
+    remove-references-to -t ${rustc} $out/bin/graphite
   '';
 
-  # There are currently no tests for the desktop application
-  doCheck = false;
+  disallowedReferences = [ rustc ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=(0-unstable-.*)"
+    ];
+  };
 
   meta = {
     description = "Open source vector graphics editor and procedural design engine";
@@ -219,4 +205,4 @@ rustPlatform.buildRustPackage {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ timon ];
   };
-}
+})
