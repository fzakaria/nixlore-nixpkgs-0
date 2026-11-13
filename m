From: "Naomi Roberts" <mia@naomieow.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shiru: 6.8.0 -> 6.10.0
Date: Fri, 13 Nov 2026 00:16:31 +0000
Message-ID: <587436.patch.284e6ce74688@nixpkgs.nixlore.dev>
In-Reply-To: <587436@nixpkgs.nixlore.dev>
References: <587436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587436/commits/284e6ce74688d76dd1fecdc09e03c8f0b74033eb
X-GitHub-Login: naomieow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Naomi Roberts <mia@naomieow.xyz>
---
 .../0001-Remove-Windows-specific-dep.patch    | 114 ++++++++----------
 pkgs/by-name/sh/shiru/package.nix             |  16 +--
 2 files changed, 56 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch b/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch
index f1619aa3c08e..811bfbbadc4e 100644
--- a/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch
+++ b/pkgs/by-name/sh/shiru/0001-Remove-Windows-specific-dep.patch
@@ -1,42 +1,48 @@
-From a8011a8d2610bc86224965a9ab9a935510af36f1 Mon Sep 17 00:00:00 2001
+From bea6c26304845a8d12cdf14728399c39afa146e5 Mon Sep 17 00:00:00 2001
 From: Naomi Roberts <mia@naomieow.xyz>
 Date: Thu, 4 Dec 2025 19:59:48 +0000
 Subject: [PATCH] Remove Windows-specific dep
 
 Signed-off-by: Naomi Roberts <mia@naomieow.xyz>
 ---
- electron/package.json       |  1 -
+ electron/package.json       |  3 +--
  electron/src/main/app.js    | 17 +----------------
- electron/webpack.config.cjs |  4 +---
- package.json                |  1 -
- pnpm-lock.yaml              | 16 ----------------
- 5 files changed, 2 insertions(+), 37 deletions(-)
+ electron/webpack.config.cjs |  6 ++----
+ pnpm-lock.yaml              | 11 -----------
+ 4 files changed, 4 insertions(+), 33 deletions(-)
 
 diff --git a/electron/package.json b/electron/package.json
-index 13d40060..d7154097 100644
+index 609bb41e..cae63530 100644
 --- a/electron/package.json
 +++ b/electron/package.json
-@@ -27,7 +27,6 @@
-     "electron-updater": "^6.8.9"
+@@ -30,7 +30,6 @@
+     "js-yaml": "^5.5.0"
    },
    "dependencies": {
--    "@paymoapp/electron-shutdown-handler": "^1.1.3",
-     "@xhayper/discord-rpc": "^1.3.4",
-     "concurrently": "^10.0.3",
-     "jimp": "0.22.12",
+-    "@paymoapp/electron-shutdown-handler": "^1.2.0",
+     "@xhayper/discord-rpc": "1.3.4",
+     "utp-native": "^2.5.3"
+   },
+@@ -44,4 +43,4 @@
+       "node"
+     ]
+   }
+-}
+\ No newline at end of file
++}
 diff --git a/electron/src/main/app.js b/electron/src/main/app.js
-index 68aeb491..7237ad09 100644
+index 9db3ae20..267b491c 100644
 --- a/electron/src/main/app.js
 +++ b/electron/src/main/app.js
-@@ -7,7 +7,6 @@ import Jimp from 'jimp'
- import fs from 'fs'
+@@ -4,7 +4,6 @@ import process from 'node:process'
+ import { youtubeServer } from './youtube.js'
  
  import { BrowserWindow, MessageChannelMain, Notification, Tray, Menu, nativeImage, app, dialog, ipcMain, powerMonitor, shell, session } from 'electron'
 -import electronShutdownHandler from '@paymoapp/electron-shutdown-handler'
  
- import { development, getWindowState, saveWindowState, getDefaultBounds } from './util.js'
- import Discord from './discord.js'
-@@ -157,21 +156,7 @@ export default class App {
+ import { development, windowBounds, timeouts, getImage, getWindowState, saveWindowState, getDefaultBounds, toXmlString } from './util.js'
+ import Debug from './debugger.js'
+@@ -178,21 +177,7 @@ export default class App {
        notification.show()
      })
  
@@ -60,10 +66,10 @@ index 68aeb491..7237ad09 100644
      this.mainWindow.loadURL(development ? 'http://localhost:5000/app.html' : `file://${join(__dirname, '/app.html')}`)
  
 diff --git a/electron/webpack.config.cjs b/electron/webpack.config.cjs
-index 716dfcf7..3c9e4d1f 100644
+index 79fb7d8f..755e2a57 100644
 --- a/electron/webpack.config.cjs
 +++ b/electron/webpack.config.cjs
-@@ -78,9 +78,7 @@ module.exports = [
+@@ -111,9 +111,7 @@ module.exports = [
        path: join(__dirname, 'build'),
        filename: 'main.js'
      },
@@ -74,73 +80,49 @@ index 716dfcf7..3c9e4d1f 100644
      resolve: {
        aliasFields: [],
        alias: {
-diff --git a/package.json b/package.json
-index b02fcb7d..4fddc6ea 100644
---- a/package.json
-+++ b/package.json
-@@ -47,7 +47,6 @@
-       "cordova-plugin-apkupdater": "patches/cordova-plugin-apkupdater.patch"
-     },
-     "onlyBuiltDependencies": [
--      "@paymoapp/electron-shutdown-handler",
-       "bufferutil",
-       "electron",
-       "electron-winstaller",
+@@ -123,4 +121,4 @@ module.exports = [
+     mode,
+     target: 'electron45.0-main'
+   }
+-]
+\ No newline at end of file
++]
 diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index 102a5cd1..5dcb8798 100644
+index 37e9c967..ef1f6240 100644
 --- a/pnpm-lock.yaml
 +++ b/pnpm-lock.yaml
-@@ -267,9 +267,6 @@ importers:
+@@ -418,9 +418,6 @@ importers:
  
    electron:
      dependencies:
 -      '@paymoapp/electron-shutdown-handler':
--        specifier: ^1.1.3
--        version: 1.1.3
+-        specifier: ^1.2.0
+-        version: 1.2.0
        '@xhayper/discord-rpc':
-         specifier: ^1.3.4
-         version: 1.3.4(bufferutil@4.1.0)(utf-8-validate@6.0.6)
-@@ -930,9 +927,6 @@ packages:
+         specifier: 1.3.4
+         version: 1.3.4(patch_hash=bf4d75980edcb02a75b239adcb24ef2d15e46bc139a2869fe0c66801237a4370)(bufferutil@4.1.0)(utf-8-validate@6.0.6)
+@@ -1097,10 +1094,6 @@ packages:
    '@obsidize/rx-console@6.2.1':
      resolution: {integrity: sha512-UXa8S8pNoDmyZ9x2UjU/GJmqEhJ/LGmAI/2V/3njNBQRIxmDFCIPJIavsRv6x+JueNZ4mU1wHE0gU7paT5iWrA==}
  
--  '@paymoapp/electron-shutdown-handler@1.1.3':
--    resolution: {integrity: sha512-DfsuC7d1F07oNzzCcarSi0oNRd6NI9elCa3Ge1iWwqttJRJC/kuBbbYEalf6tSeCEK8D6Q+5reabkkexBKjB/w==}
+-  '@paymoapp/electron-shutdown-handler@1.2.0':
+-    resolution: {integrity: sha512-5mQE21J880AI9KWvAAzstaIEPjKBn8iQvM1Hk4H+jwiV5iVHL8N6M7EZXXnOplOnJPul64xY3/TDNp8IfYAkOw==}
+-    engines: {node: '>=20.11'}
 -
    '@peculiar/asn1-cms@2.7.0':
      resolution: {integrity: sha512-hew63shtzzvBcSHbhm+cyAmKe6AIfinT9hzEqSPjDC6opTTMKmTkQ0gHuN2KsWlvqiKw1S/fS94fhag/FJkioQ==}
  
-@@ -3961,9 +3955,6 @@ packages:
-   node-addon-api@4.3.0:
-     resolution: {integrity: sha512-73sE9+3UaLYYFmDsFZnqCInzPyh3MqIwZO9cw58yIqAZhONrrabrYyYe3TuIqtIiOuTXVhsGau8hcrhhwSsDIQ==}
- 
--  node-addon-api@5.1.0:
--    resolution: {integrity: sha512-eh0GgfEkpnoWDq+VY8OyvYhFEzBk6jIYbRKdIlyTiAXIVJ8PyBaKb0rp7oDtoddbdoHWhq8wwr+XZ81F1rpNdA==}
--
-   node-addon-api@6.1.0:
-     resolution: {integrity: sha512-+eawOlIgy680F0kBzPUNFhMZGtJ1YmqM6l4+Crf4IkImjYrO/mqPwRMh352g23uIaQKFItcQ64I7KMaJxHgAVA==}
- 
-@@ -6812,11 +6803,6 @@ snapshots:
+@@ -5980,10 +5973,6 @@ snapshots:
  
    '@obsidize/rx-console@6.2.1': {}
  
--  '@paymoapp/electron-shutdown-handler@1.1.3':
+-  '@paymoapp/electron-shutdown-handler@1.2.0':
 -    dependencies:
--      node-addon-api: 5.1.0
--      prebuild-install: 7.1.3
+-      node-gyp-build: 4.8.4
 -
    '@peculiar/asn1-cms@2.7.0':
      dependencies:
        '@peculiar/asn1-schema': 2.7.0
-@@ -10388,8 +10374,6 @@ snapshots:
- 
-   node-addon-api@4.3.0: {}
- 
--  node-addon-api@5.1.0: {}
--
-   node-addon-api@6.1.0: {}
- 
-   node-api-version@0.2.1:
 -- 
-2.54.0
+2.56.0
 
diff --git a/pkgs/by-name/sh/shiru/package.nix b/pkgs/by-name/sh/shiru/package.nix
index 4c786b5fa336..07b24b9bfc55 100644
--- a/pkgs/by-name/sh/shiru/package.nix
+++ b/pkgs/by-name/sh/shiru/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   stdenv,
-  pnpm_10,
+  pnpm_12,
   nodejs,
   fetchFromGitHub,
   python3,
-  electron_42,
+  electron_45,
   makeDesktopItem,
   makeBinaryWrapper,
   copyDesktopItems,
@@ -14,18 +14,18 @@
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
-  electron = electron_42;
+  pnpm = pnpm_12;
+  electron = electron_45;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "shiru";
-  version = "6.8.0";
+  version = "6.10.0";
 
   src = fetchFromGitHub {
     owner = "RockinChaos";
     repo = "shiru";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9bSFTjoQSslye0kML8co0QKTLaN9KOMo8W3QEMxOeqE=";
+    hash = "sha256-EInwshV1JSDnNxY4VsiDMPHLLBQ+xFHh5aQuzAg8D5g=";
   };
 
   patches = [
@@ -49,8 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     prePnpmInstall = ''
       cd electron
     '';
-    fetcherVersion = 3;
-    hash = "sha256-4WlYGN5MicJZ9b/XObLjttznLh24DEbQwLS/rW4mrsI=";
+    fetcherVersion = 5;
+    hash = "sha256-hez5RgvuqlSJ9Nmeu56v6Tcz3Am5vVwhsDqWXCgbwJE=";
   };
 
   buildPhase = ''
