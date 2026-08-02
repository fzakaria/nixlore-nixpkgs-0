From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clonehero: modernize, add update script
Date: Sun, 02 Aug 2026 15:15:24 +0000
Message-ID: <548447.patch.efd1bbda01a4@nixpkgs.nixlore.dev>
In-Reply-To: <548447@nixpkgs.nixlore.dev>
References: <548447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548447/commits/efd1bbda01a40cb5183daee3308c7edfcf18157d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clonehero/package.nix | 39 +++++++++++++++++++--------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index b5c40213ce42..b5e65b22e150 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -3,6 +3,9 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
   gtk3,
   zlib,
   alsa-lib,
@@ -19,7 +22,6 @@
   udev,
   vulkan-loader, # (not used by default, enable in settings menu)
   wayland, # (not used by default, enable with SDL_VIDEODRIVER=wayland - doesn't support HiDPI)
-  makeDesktopItem,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xy7/3SDNgKw67ikA7CtRVK2gNrfjqx4cTDeRUkkSBKo=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+  ];
 
   buildInputs = [
     # Load-time libraries (loaded from DT_NEEDED section in ELF binary)
@@ -56,14 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "clonehero";
-    desktopName = "Clone Hero";
-    comment = finalAttrs.meta.description;
-    icon = "clonehero";
-    exec = "clonehero";
-    categories = [ "Game" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "clonehero";
+      desktopName = "Clone Hero";
+      comment = finalAttrs.meta.description;
+      icon = "clonehero";
+      exec = "clonehero";
+      categories = [ "Game" ];
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -74,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p "$out/share"
     cp -r clonehero_Data "$out/share/clonehero"
-    install -Dm644 "$desktopItem/share/applications/clonehero.desktop" "$out/share/applications/clonehero.desktop"
 
     mkdir -p "$out/bin" "$out/share/icons/hicolor/128x128/apps"
     ln -s "$out/libexec/clonehero/clonehero" "$out/bin/clonehero"
@@ -115,10 +124,18 @@ stdenv.mkDerivation (finalAttrs: {
       "$out/lib/clonehero/UnityPlayer.so"
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)-final$"
+    ];
+  };
+
   meta = {
     description = "Clone of Guitar Hero and Rockband-style games";
     homepage = "https://clonehero.net";
     license = lib.licenses.unfree;
+    mainProgram = "clonehero";
     maintainers = with lib.maintainers; [
       kira-bruneau
       syboxez
