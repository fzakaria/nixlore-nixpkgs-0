From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud{33,34,35}Packages.apps.whiteboard: match backend server version
Date: Thu, 22 Oct 2026 16:01:27 +0000
Message-ID: <577435.patch.d9accb67e235@nixpkgs.nixlore.dev>
In-Reply-To: <577435@nixpkgs.nixlore.dev>
References: <577435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577435/commits/d9accb67e23559036e5ce2325950e5e4ae367eea
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nextcloud-whiteboard-server/package.nix   | 19 +++++++++++++++++--
 pkgs/servers/nextcloud/packages/33.json       | 10 ----------
 pkgs/servers/nextcloud/packages/34.json       | 10 ----------
 pkgs/servers/nextcloud/packages/35.json       | 10 ----------
 pkgs/servers/nextcloud/packages/default.nix   |  2 ++
 .../nextcloud/packages/nextcloud-apps.json    |  1 -
 6 files changed, 19 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index 0a0af58b3822..8a523e41f612 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -2,11 +2,11 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  stdenv,
   makeWrapper,
   nodejs,
   npm-lockfile-fix,
   nix-update-script,
+  fetchNextcloudApp,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "nextcloud-whiteboard-server";
@@ -34,7 +34,22 @@ buildNpmPackage (finalAttrs: {
       --add-flags "$out/lib/node_modules/whiteboard/websocket_server/main.js"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.app = fetchNextcloudApp {
+    appName = "whiteboard";
+    appVersion = finalAttrs.version;
+    hash = "sha256-4JWPiSvy8Xmv7mhepHD4EwzgoAk6kiIaiLpKntLSheM=";
+    license = "agpl3Plus";
+    homepage = "https://github.com/nextcloud/whiteboard";
+    url = "https://github.com/nextcloud-releases/whiteboard/releases/download/v${finalAttrs.version}/whiteboard-v${finalAttrs.version}.tar.gz";
+    description = "Whiteboard app";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "app"
+    ];
+  };
 
   meta = {
     description = "Backend server for the Nextcloud Whiteboard app";
diff --git a/pkgs/servers/nextcloud/packages/33.json b/pkgs/servers/nextcloud/packages/33.json
index a379af90439d..8871b17452f9 100644
--- a/pkgs/servers/nextcloud/packages/33.json
+++ b/pkgs/servers/nextcloud/packages/33.json
@@ -548,15 +548,5 @@
     "licenses": [
       "AGPL-3.0-or-later"
     ]
-  },
-  "whiteboard": {
-    "hash": "sha256-uj29Wz8aDTSvNoMFrHf9oGMwdFe4vRQ5Vcw1k9DO7r0=",
-    "url": "https://github.com/nextcloud-releases/whiteboard/releases/download/v2.1.2/whiteboard-v2.1.2.tar.gz",
-    "version": "2.1.2",
-    "description": "The official whiteboard app for Nextcloud. It allows users to create and share whiteboards with other users and collaborate in real-time.\n\n**Whiteboard requires a separate collaboration server to work.** Please see the [documentation](https://github.com/nextcloud/whiteboard?tab=readme-ov-file#backend) on how to install it.\n\n- 🎨 Drawing shapes, writing text, connecting elements\n- 📝 Real-time collaboration\n- 🖼️ Add images with drag and drop\n- 📊 Easily add mermaid diagrams\n- ✨ Use the Smart Picker to embed other elements from Nextcloud\n- 📦 Image export\n- 💪 Strong foundation: We use Excalidraw as our base library",
-    "homepage": "https://github.com/nextcloud/whiteboard",
-    "licenses": [
-      "agpl"
-    ]
   }
 }
diff --git a/pkgs/servers/nextcloud/packages/34.json b/pkgs/servers/nextcloud/packages/34.json
index 40dffb56659c..bb37be5dfbd1 100644
--- a/pkgs/servers/nextcloud/packages/34.json
+++ b/pkgs/servers/nextcloud/packages/34.json
@@ -548,15 +548,5 @@
     "licenses": [
       "AGPL-3.0-or-later"
     ]
-  },
-  "whiteboard": {
-    "hash": "sha256-uj29Wz8aDTSvNoMFrHf9oGMwdFe4vRQ5Vcw1k9DO7r0=",
-    "url": "https://github.com/nextcloud-releases/whiteboard/releases/download/v2.1.2/whiteboard-v2.1.2.tar.gz",
-    "version": "2.1.2",
-    "description": "The official whiteboard app for Nextcloud. It allows users to create and share whiteboards with other users and collaborate in real-time.\n\n**Whiteboard requires a separate collaboration server to work.** Please see the [documentation](https://github.com/nextcloud/whiteboard?tab=readme-ov-file#backend) on how to install it.\n\n- 🎨 Drawing shapes, writing text, connecting elements\n- 📝 Real-time collaboration\n- 🖼️ Add images with drag and drop\n- 📊 Easily add mermaid diagrams\n- ✨ Use the Smart Picker to embed other elements from Nextcloud\n- 📦 Image export\n- 💪 Strong foundation: We use Excalidraw as our base library",
-    "homepage": "https://github.com/nextcloud/whiteboard",
-    "licenses": [
-      "agpl"
-    ]
   }
 }
diff --git a/pkgs/servers/nextcloud/packages/35.json b/pkgs/servers/nextcloud/packages/35.json
index e749b2c66496..797e54ceecf1 100644
--- a/pkgs/servers/nextcloud/packages/35.json
+++ b/pkgs/servers/nextcloud/packages/35.json
@@ -548,15 +548,5 @@
     "licenses": [
       "AGPL-3.0-or-later"
     ]
-  },
-  "whiteboard": {
-    "hash": "sha256-uj29Wz8aDTSvNoMFrHf9oGMwdFe4vRQ5Vcw1k9DO7r0=",
-    "url": "https://github.com/nextcloud-releases/whiteboard/releases/download/v2.1.2/whiteboard-v2.1.2.tar.gz",
-    "version": "2.1.2",
-    "description": "The official whiteboard app for Nextcloud. It allows users to create and share whiteboards with other users and collaborate in real-time.\n\n**Whiteboard requires a separate collaboration server to work.** Please see the [documentation](https://github.com/nextcloud/whiteboard?tab=readme-ov-file#backend) on how to install it.\n\n- 🎨 Drawing shapes, writing text, connecting elements\n- 📝 Real-time collaboration\n- 🖼️ Add images with drag and drop\n- 📊 Easily add mermaid diagrams\n- ✨ Use the Smart Picker to embed other elements from Nextcloud\n- 📦 Image export\n- 💪 Strong foundation: We use Excalidraw as our base library",
-    "homepage": "https://github.com/nextcloud/whiteboard",
-    "licenses": [
-      "agpl"
-    ]
   }
 }
diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
index 9e85f589370d..e4be740f5fde 100644
--- a/pkgs/servers/nextcloud/packages/default.nix
+++ b/pkgs/servers/nextcloud/packages/default.nix
@@ -10,6 +10,7 @@
   callPackage,
   ncVersion,
   nextcloud-notify_push,
+  nextcloud-whiteboard-server,
 }:
 
 let
@@ -53,6 +54,7 @@ let
         ) pkgs
         // {
           notify_push = nextcloud-notify_push.app;
+          whiteboard = nextcloud-whiteboard-server.app;
         }
       )
     ) generatedJson;
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 2308303dd9a7..5f56bdcfa0ba 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -60,5 +60,4 @@
 , "uppush": "agpl3Plus"
 , "user_oidc": "agpl3Plus"
 , "user_saml": "agpl3Plus"
-, "whiteboard": "agpl3Plus"
 }
