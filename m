From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: add runtime dependencies
Date: Fri, 13 Nov 2026 18:16:25 +0000
Message-ID: <587790.patch.a0c1bed383de@nixpkgs.nixlore.dev>
In-Reply-To: <587790@nixpkgs.nixlore.dev>
References: <587790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587790/commits/a0c1bed383de8305d35ca820507210005049fa53
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 122f4140ed19..640f7272afeb 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -40,6 +40,9 @@
   pipewire,
   alsa-plugins,
   wrapGAppsHook4,
+  wtype,
+  dotool,
+  wl-clipboard,
 
   # Cross-platform
   onnxruntime,
@@ -208,6 +211,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --set ALSA_PLUGIN_DIR "${finalAttrs.passthru.alsaPluginDirectory}"
       # Disable the in-app updater
       --set HANDY_DISABLE_UPDATER 1
+      # Wayland text injection
+      --suffix PATH : ${
+        lib.makeBinPath [
+          wtype
+          dotool
+          wl-clipboard
+        ]
+      }
     )
   '';
 
@@ -305,6 +316,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       faukah
       philocalyst
+      structix
     ];
     platforms = with lib.platforms; linux ++ darwin;
   };
