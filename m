From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Mon, 15 Jun 2026 18:23:53 +0000
Message-ID: <527809.c4711055115@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4711055115
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or instead of having a separate derivation, you could just use `rustPlatform.cargoSetupHook` and let the Node build process build the rust binary as well. I didn't do it in this patch, but if you do this, make the dependencies be conditional on Linux.

```patch
diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 2baea605a354..d08255372cd9 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -10,10 +10,8 @@
   rsync,
   stdenv,
   nodejs_22,
-  _experimental-update-script-combinators,
-  pkg-config,
+  cargo,
   rustPlatform,
-  wayland,
   cacert,
 }:
 let
@@ -27,23 +25,6 @@ let
     tag = "v${version}";
     hash = "sha256-WjbyBX5VcU4ScTXNs3axLiLRZf30yuCZcK5Y3npcKCI=";
   };
-
-  wayland-idle-helper = rustPlatform.buildRustPackage {
-    pname = "wayland-idle-helper";
-    inherit version src;
-    sourceRoot = "source/electron/wayland-idle-helper";
-
-    nativeBuildInputs = [ pkg-config ];
-
-    buildInputs = [ wayland ];
-
-    cargoHash = "sha256-u/GjzX8zykIqJlMR/611ADX2EcD1cb4Qr94EkI2sdlA=";
-
-    meta = {
-      platforms = lib.platforms.linux;
-      mainProgram = "wayland-idle-helper";
-    };
-  };
 in
 buildNpmPackage rec {
   pname = "super-productivity";
@@ -99,13 +80,28 @@ buildNpmPackage rec {
   makeCacheWritable = true;
   npmDepsFetcherVersion = 2;
 
+  cargoRoot = "electron/wayland-idle-helper";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-u/GjzX8zykIqJlMR/611ADX2EcD1cb4Qr94EkI2sdlA=";
+  };
+
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     CHROMEDRIVER_SKIP_DOWNLOAD = "true";
-    SP_SKIP_WAYLAND_IDLE_HELPER_BUILD = "1";
   };
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    cargo
+    copyDesktopItems
+    rustPlatform.cargoSetupHook
+  ];
 
   postPatch = ''
     substituteInPlace electron-builder.yaml \
@@ -156,14 +152,13 @@ buildNpmPackage rec {
       else
         ''
           mkdir -p $out/share/{superproductivity,icons/hicolor/scalable/apps}
-          cp -r .tmp/app-builds/*-unpacked/resources/app.asar $out/share/superproductivity
+          cp -r .tmp/app-builds/*-unpacked/{resources/app.asar,wayland-idle-helper} $out/share/superproductivity
           cp electron/assets/icons/ico-circled.svg $out/share/icons/hicolor/scalable/apps/superproductivity.svg
           makeWrapper '${lib.getExe electron}' "$out/bin/superproductivity" \
             --add-flags "$out/share/superproductivity/app.asar" \
             --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
             --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
             --inherit-argv0
-          ln -s ${lib.getExe wayland-idle-helper} $out/share/superproductivity/wayland-idle-helper
         ''
     }
 
@@ -191,17 +186,7 @@ buildNpmPackage rec {
     })
   ];
 
-  passthru = {
-    inherit wayland-idle-helper;
-
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { attrPath = "super-productivity"; })
-      (nix-update-script {
-        attrPath = "super-productivity.wayland-idle-helper";
-        extraArgs = [ "--version=skip" ];
-      })
-    ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "To Do List / Time Tracker with Jira Integration";
```
