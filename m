From: "Ohjne" <er@le.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aonsoku: 0.9.1 -> 0.13.0
Date: Mon, 23 Mar 2026 16:36:09 +0000
Message-ID: <502708.patch.daf9a6b815c8@nixpkgs.nixlore.dev>
In-Reply-To: <502708@nixpkgs.nixlore.dev>
References: <502708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502708/commits/daf9a6b815c8489a7a4bedf0109fbd4b31b6d0d1
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ohjne <er@le.com>
---
 pkgs/by-name/ao/aonsoku/fix_appid.patch      |  13 +++
 pkgs/by-name/ao/aonsoku/package.nix          | 104 +++++++++++++------
 pkgs/by-name/ao/aonsoku/remove_updater.patch |  54 +++-------
 3 files changed, 102 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/ao/aonsoku/fix_appid.patch

diff --git a/pkgs/by-name/ao/aonsoku/fix_appid.patch b/pkgs/by-name/ao/aonsoku/fix_appid.patch
new file mode 100644
index 000000000000..ba18dde49a8e
--- /dev/null
+++ b/pkgs/by-name/ao/aonsoku/fix_appid.patch
@@ -0,0 +1,13 @@
+diff --git a/electron/main/index.ts b/electron/main/index.ts
+index 78256e3..93e3881 100644
+--- a/electron/main/index.ts
++++ b/electron/main/index.ts
+@@ -4,6 +4,8 @@ import { createAppMenu } from './core/menu'
+ import { initAutoUpdater } from './core/updater'
+ import { createWindow, mainWindow } from './window'
+ 
++app.setDesktopName("Aonsoku.desktop")
++
+ export let isQuitting = false
+ 
+ const currentDesktop = process.env.XDG_CURRENT_DESKTOP ?? ''
diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index 105044b9de54..fcaaf28a4ad6 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -1,60 +1,102 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  rustPlatform,
-  cargo-tauri,
   nodejs,
-  pnpm_8,
+  pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pkg-config,
-  wrapGAppsHook3,
-  openssl,
-  webkitgtk_4_1,
-  glib-networking,
+  makeWrapper,
+  electron,
   nix-update-script,
+  makeDesktopItem,
+  copyDesktopItems,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "aonsoku";
-  version = "0.9.1";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "victoralvesf";
     repo = "aonsoku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qlc7P222e6prYG30iVTAZhP772za3H7gVszfWvOr2NM=";
+    hash = "sha256-jpBO5MqOc18KGncpOWB/3IjCgkWb2zFfNxTpkcayZwo=";
   };
 
-  # lockfileVersion: '6.0' need old pnpm
+  patches = [
+    ./remove_updater.patch
+    ./fix_appid.patch
+  ];
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_8;
+    pnpm = pnpm_9;
     fetcherVersion = 3;
-    hash = "sha256-gOPjNZCljr8OvU/xLs9ZQ27dl3RatscXddOyPfSVdoE=";
+    hash = "sha256-B5bEAj6Ii/c7ZZobQmc8nHFbpBX9n/eYwRZ7lsLs3fk=";
   };
 
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = finalAttrs.cargoRoot;
-
-  cargoHash = "sha256-8UtfL8iB1XKP31GT9Ok5hIQSobQTm681uiluG+IhK/s=";
-
-  patches = [ ./remove_updater.patch ];
-
   nativeBuildInputs = [
     nodejs
+    pnpm_9
     pnpmConfigHook
-    pnpm_8
-    cargo-tauri.hook
-    pkg-config
-    wrapGAppsHook3
+    makeWrapper
+    electron
+    copyDesktopItems
   ];
 
-  buildInputs = [
-    openssl
-    webkitgtk_4_1
-    glib-networking
+  buildInputs = [ finalAttrs.pnpmDeps ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "aonsoku";
+      desktopName = "Aonsoku";
+      comment = "Modern desktop client for Navidrome/Subsonic servers";
+      exec = "Aonsoku";
+      icon = "aonsoku";
+      categories = [
+        "AudioVideo"
+        "Audio"
+        "Music"
+        "Player"
+      ];
+      startupWMClass = "Aonsoku";
+    })
   ];
 
+  preConfigure = ''
+    export ELECTRON_SKIP_BINARY_DOWNLOAD=1
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    pnpm run electron:build
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/aonsoku/out
+    cp -r out/* $out/lib/aonsoku/out/
+
+    mkdir -p $out/lib/aonsoku/out/main/resources
+    cp -r resources/* $out/lib/aonsoku/out/main/resources/
+
+    cp -r node_modules $out/lib/aonsoku/
+
+    mkdir -p $out/bin
+    makeWrapper ${electron}/bin/electron $out/bin/Aonsoku \
+      --add-flags $out/lib/aonsoku/out/main/index.js \
+      --set ELECTRON_IS_DEV 0
+
+    mkdir -p $out/share/icons/hicolor/512x512/apps
+    cp resources/icons/icon.png \
+      $out/share/icons/hicolor/512x512/apps/aonsoku.png
+
+    runHook postInstall
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -62,7 +104,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/victoralvesf/aonsoku";
     changelog = "https://github.com/victoralvesf/aonsoku/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ genga898 ];
+    maintainers = with lib.maintainers; [
+      genga898
+    ];
     mainProgram = "Aonsoku";
   };
 })
diff --git a/pkgs/by-name/ao/aonsoku/remove_updater.patch b/pkgs/by-name/ao/aonsoku/remove_updater.patch
index 8145cf552b63..1dcb401daae7 100644
--- a/pkgs/by-name/ao/aonsoku/remove_updater.patch
+++ b/pkgs/by-name/ao/aonsoku/remove_updater.patch
@@ -1,39 +1,15 @@
-diff --git a/src-tauri/src/main.rs b/src-tauri/src/main.rs
-index 112ee8e..35137f2 100644
---- a/src-tauri/src/main.rs
-+++ b/src-tauri/src/main.rs
-@@ -50,7 +50,6 @@ fn main() {
-             Ok(())
-         })
-         .plugin(tauri_plugin_shell::init())
--        .plugin(tauri_plugin_updater::Builder::new().build())
-         .plugin(tauri_plugin_process::init())
-         .plugin(tauri_plugin_os::init())
-         .invoke_handler(tauri::generate_handler![commands::download_file])
-diff --git a/src-tauri/tauri.conf.json b/src-tauri/tauri.conf.json
-index 3afc5f6..19785e5 100644
---- a/src-tauri/tauri.conf.json
-+++ b/src-tauri/tauri.conf.json
-@@ -8,7 +8,6 @@
-   "bundle": {
-     "active": true,
-     "category": "Music",
--    "createUpdaterArtifacts": true,
-     "targets": "all",
-     "icon": [
-       "icons/32x32.png",
-@@ -26,14 +25,6 @@
-   "productName": "Aonsoku",
-   "mainBinaryName": "Aonsoku",
-   "identifier": "com.victoralvesf.aonsoku",
--  "plugins": {
--    "updater": {
--      "pubkey": "dW50cnVzdGVkIGNvbW1lbnQ6IG1pbmlzaWduIHB1YmxpYyBrZXk6IDRDNTlENjZCNTJFRDdDRDAKUldUUWZPMVNhOVpaVENsbXg5RTM1TzFnME43TmZoaHU5bWplS1VSSW9YcE1QT0w1ZHRIWHNUOVoK",
--      "endpoints": [
--        "https://github.com/victoralvesf/aonsoku/releases/latest/download/latest.json"
--      ]
--    }
--  },
-   "app": {
-     "withGlobalTauri": true,
-     "security": {
+diff --git a/src/app/observers/update-observer.tsx b/src/app/observers/update-observer.tsx
+index 7dd77aa..4a88a4f 100644
+--- a/src/app/observers/update-observer.tsx
++++ b/src/app/observers/update-observer.tsx
+@@ -30,8 +30,8 @@ export function UpdateObserver() {
+ 
+   const { data: updateCheckResult } = useQuery({
+     queryKey: [queryKeys.update.check],
+-    queryFn: async () => await window.api.checkForUpdates(),
+-    enabled: !remindOnNextBoot,
++    queryFn: async () => ({ files: [] }),
++    enabled: false,
+     refetchOnWindowFocus: false,
+     refetchOnMount: false,
+     staleTime: Infinity,
