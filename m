From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] portmaster: use wrapGAppsHook3
Date: Mon, 19 Oct 2026 13:09:36 +0000
Message-ID: <575990.patch.809c9534c7bd@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/809c9534c7bd42a4b3e8454148889215df94e3ea
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop app is a GTK 3 application: Tauri 2 uses webkit2gtk-4.1
and the gtk-sys 0.18 bindings. wrapGAppsHook4 added gtk4 and its media
stack (GStreamer plugins, FFmpeg, PipeWire, Vulkan) to the closure,
which made it about 318 MiB larger.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/po/portmaster/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
index 123fc72fb20f..223547eb24ed 100644
--- a/pkgs/by-name/po/portmaster/package.nix
+++ b/pkgs/by-name/po/portmaster/package.nix
@@ -21,7 +21,7 @@
   stdenv,
   unzip,
   webkitgtk_4_1,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   zip,
 }:
 
@@ -101,7 +101,7 @@ let
     nativeBuildInputs = [
       cargo-tauri.hook
       pkg-config
-      wrapGAppsHook4
+      wrapGAppsHook3
     ];
 
     buildInputs = [
@@ -158,7 +158,7 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     makeBinaryWrapper
-    wrapGAppsHook4
+    wrapGAppsHook3
     zip
   ];
 
