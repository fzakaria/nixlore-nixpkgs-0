From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] betaflight-configurator: 10.10.0 -> 2026.6.2
Date: Fri, 13 Nov 2026 02:06:45 +0000
Message-ID: <587469.patch.7525e738a926@nixpkgs.nixlore.dev>
In-Reply-To: <587469@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469/commits/7525e738a926f11a83147ae1531936ea5a014686
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix    | 80 +++++++++----------
 1 file changed, 38 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 88aade30c7de..97705e155777 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -1,61 +1,57 @@
 {
   lib,
-  stdenv,
-  fetchurl,
-  unzip,
-  makeDesktopItem,
-  copyDesktopItems,
-  nwjs,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
   wrapGAppsHook3,
-  gsettings-desktop-schemas,
-  gtk3,
+  webkitgtk_4_1,
+  glib-networking,
+  udev,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "betaflight-configurator";
-  version = "10.10.0";
-  src = fetchurl {
-    url = "https://github.com/betaflight/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_${finalAttrs.version}_linux64-portable.zip";
-    sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+  version = "2026.6.2";
+  src = fetchFromGitHub {
+    owner = "betaflight";
+    repo = "betaflight-configurator";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-vh95IiGBaMLtmn87f/fsvP5qM+DgU7CP1+19t3oi5rs=";
   };
 
-  # remove large unneeded files
-  postUnpack = ''
-    find -name "lib*.so" -delete
-  '';
+  cargoHash = "sha256-UNrUFmGfnryO4RWnst64C0AQN2cR+ioTtybtl6azMcA=";
+  cargoRoot = "src-tauri";
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-M6k/wXnLgmt2HyfnDW0XcOY/zfngjaDRHoASGkngfX0=";
+    fetcherVersion = 2;
+  };
 
   nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+    pkg-config
     wrapGAppsHook3
-    unzip
-    copyDesktopItems
   ];
 
   buildInputs = [
-    gsettings-desktop-schemas
-    gtk3
+    webkitgtk_4_1
+    glib-networking
+    udev
   ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = finalAttrs.pname;
-      exec = finalAttrs.pname;
-      icon = finalAttrs.pname;
-      comment = "Betaflight configuration tool";
-      desktopName = "Betaflight Configurator";
-      genericName = "Flight controller configuration tool";
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin \
-             $out/opt/${finalAttrs.pname}
-
-    cp -r . $out/opt/${finalAttrs.pname}/
-    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png
-
-    makeWrapper ${nwjs}/bin/nw $out/bin/${finalAttrs.pname} --add-flags $out/opt/${finalAttrs.pname}
-    runHook postInstall
+  postPatch = ''
+    # Replace commitHash used by the app
+    substituteInPlace vite.config.js \
+      --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
   '';
 
   meta = {
