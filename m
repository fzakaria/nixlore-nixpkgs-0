From: "Ben C" <ben@bwc9876.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] owmods-gui: use nix-update-script, macos support
Date: Tue, 28 Apr 2026 19:26:47 +0000
Message-ID: <514516.patch.c3b6801b8d36@nixpkgs.nixlore.dev>
In-Reply-To: <514516@nixpkgs.nixlore.dev>
References: <514516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514516/commits/c3b6801b8d363553e0168841f20188fd1cb24a19
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-gui/package.nix | 132 +++++++++++++------------
 1 file changed, 70 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index 16110dc08277..6e364c17b342 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   libsoup_3,
   dbus,
@@ -7,25 +8,54 @@
   librsvg,
   webkitgtk_4_1,
   pkg-config,
+  cargo-tauri,
   wrapGAppsHook3,
-  makeDesktopItem,
-  copyDesktopItems,
   rustPlatform,
   buildNpmPackage,
   fetchFromGitHub,
+  makeBinaryWrapper,
   mono,
+  jq,
   wrapWithMono ? true,
+  nix-update-script,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+let
   pname = "owmods-gui";
   version = "0.15.6";
-
   src = fetchFromGitHub {
     owner = "ow-mods";
     repo = "ow-mod-man";
-    tag = "gui_v${finalAttrs.version}";
+    tag = "gui_v${version}";
     hash = "sha256-2jf9yjvWvE6If2ChdbgdLwSJtyj4AYSKkV9E7jgQ3G8=";
   };
+  frontend = buildNpmPackage {
+    pname = "owmods-gui-ui";
+    inherit version;
+
+    env.VITE_VERSION_SUFFIX = "-nix";
+
+    src = "${src}/owmods_gui/frontend";
+
+    packageJSON = "${src}/owmods_gui/frontend/package.json";
+    npmDepsHash = "sha256-Ske3EFiLDPMLI2ln65pZL22pExT/OfT0v0x+TxiZjQo=";
+
+    postBuild = ''
+      cp -r ../dist/ $out
+    '';
+    distPhase = "true";
+    dontInstall = true;
+    installInPlace = true;
+    distDir = "../dist";
+
+    meta = {
+      description = "Web frontend for the Outer Wilds Mod Manager";
+      homepage = "https://github.com/ow-mods/ow-mod-man/tree/main/owmods_gui/frontend";
+      license = lib.licenses.gpl3Plus;
+    };
+  };
+in
+rustPlatform.buildRustPackage {
+  inherit pname version src;
 
   cargoHash = "sha256-UsqkamsWyJ+SUOD8Ab0wZIfcL6NBe0kKbLXSm7rFOGM=";
 
@@ -35,12 +65,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    cargo-tauri.hook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
-    copyDesktopItems
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     libsoup_3
     glib
@@ -51,68 +86,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildAndTestSubdir = "owmods_gui/backend";
 
-  preFixup = lib.optionalString wrapWithMono "gappsWrapperArgs+=(--prefix PATH : '${mono}/bin')";
-
-  postPatch =
-    let
-      frontend = buildNpmPackage {
-        inherit (finalAttrs) version;
-
-        env.VITE_VERSION_SUFFIX = "-nix";
-
-        pname = "owmods-gui-ui";
-        src = "${finalAttrs.src}/owmods_gui/frontend";
-
-        packageJSON = "${finalAttrs.src}/owmods_gui/frontend/package.json";
-        npmDepsHash = "sha256-Ske3EFiLDPMLI2ln65pZL22pExT/OfT0v0x+TxiZjQo=";
-
-        postBuild = ''
-          cp -r ../dist/ $out
-        '';
-        distPhase = "true";
-        dontInstall = true;
-        installInPlace = true;
-        distDir = "../dist";
-
-        meta = {
-          description = "Web frontend for the Outer Wilds Mod Manager";
-          homepage = "https://github.com/ow-mods/ow-mod-man/tree/main/owmods_gui/frontend";
-          license = lib.licenses.gpl3Plus;
-        };
-      };
-    in
-    ''
-      substituteInPlace owmods_gui/backend/tauri.conf.json \
-        --replace-fail '"frontendDist": "../dist"' '"frontendDist": "${frontend}"'
-    '';
+  preFixup = lib.optionalString (
+    stdenv.hostPlatform.isLinux && wrapWithMono
+  ) "gappsWrapperArgs+=(--prefix PATH : '${mono}/bin')";
 
-  postInstall = ''
-    install -DT owmods_gui/backend/icons/128x128@2x.png $out/share/icons/hicolor/256x256@2/apps/outer-wilds-mod-manager.png
-    install -DT owmods_gui/backend/icons/128x128.png $out/share/icons/hicolor/128x128/apps/outer-wilds-mod-manager.png
-    install -DT owmods_gui/backend/icons/32x32.png $out/share/icons/hicolor/32x32/apps/outer-wilds-mod-manager.png
+  postPatch = ''
+    ${lib.getExe jq} \
+      'del(.plugins.tauri.updater) | .build.frontendDist = "${frontend}" | del(.build.beforeBuildCommand) | .bundle.createUpdaterArtifacts = false' owmods_gui/backend/tauri.conf.json > owmods_gui/backend/new.tauri.conf.json;
+    mv owmods_gui/backend/new.tauri.conf.json owmods_gui/backend/tauri.conf.json
+  '';
 
-    mv $out/bin/owmods_gui $out/bin/outer-wilds-mod-manager
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/bin"
+    makeWrapper "$out/Applications/Outer Wilds Mod Manager.app/Contents/MacOS/owmods_gui" "$out/bin/owmods_gui" ${lib.optionalString wrapWithMono "--set MONO_BINARY ${lib.getExe mono}"}
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "outer-wilds-mod-manager";
-      exec = "outer-wilds-mod-manager %u";
-      icon = "outer-wilds-mod-manager";
-      desktopName = "Outer Wilds Mod Manager";
-      categories = [ "Game" ];
-      comment = "Manage Outer Wilds Mods";
-      mimeTypes = [ "x-scheme-handler/owmods" ];
-    })
-  ];
+  passthru = {
+    inherit frontend;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+        "--version-regex"
+        "gui_v(.*)"
+      ];
+    };
+  };
 
   meta = {
     description = "GUI version of the mod manager for Outer Wilds Mod Loader";
     homepage = "https://github.com/ow-mods/ow-mod-man/tree/main/owmods_gui";
-    downloadPage = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${finalAttrs.version}";
-    changelog = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${finalAttrs.version}";
-    mainProgram = "outer-wilds-mod-manager";
-    platforms = lib.platforms.linux;
+    downloadPage = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${version}";
+    changelog = "https://github.com/ow-mods/ow-mod-man/releases/tag/gui_v${version}";
+    mainProgram = "owmods_gui";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       bwc9876
@@ -120,4 +128,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
       spoonbaker
     ];
   };
-})
+}
