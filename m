From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: Expose desktop item in `passthru`
Date: Sun, 29 Mar 2026 17:05:35 +0000
Message-ID: <504752.patch.08704cd45ad5@nixpkgs.nixlore.dev>
In-Reply-To: <504752@nixpkgs.nixlore.dev>
References: <504752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504752/commits/08704cd45ad518cb8607775458bf2fb3d5b5fa52
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For referencing it in `xdg.mime.defaultApplications` and similar.

Helps with #347835.
---
 .../instant-messengers/discord/linux.nix      | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index be18e03f563d..78d9472c4091 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -78,6 +78,20 @@
 }:
 
 let
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = binaryName;
+    icon = pname;
+    inherit desktopName;
+    genericName = meta.description;
+    categories = [
+      "Network"
+      "InstantMessaging"
+    ];
+    mimeTypes = [ "x-scheme-handler/discord" ];
+    startupWMClass = "discord";
+  };
+
   discordMods = [
     withVencord
     withEquicord
@@ -235,23 +249,9 @@ stdenv.mkDerivation (finalAttrs: {
       echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/opt/${binaryName}/resources/app/injector.js
     '';
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = binaryName;
-    icon = pname;
-    inherit desktopName;
-    genericName = meta.description;
-    categories = [
-      "Network"
-      "InstantMessaging"
-    ];
-    mimeTypes = [ "x-scheme-handler/discord" ];
-    startupWMClass = "discord";
-  };
-
   passthru = {
     # make it possible to run disableBreakingUpdates standalone
-    inherit disableBreakingUpdates;
+    inherit desktopItem disableBreakingUpdates;
     updateScript = ./update.py;
 
     tests = {
