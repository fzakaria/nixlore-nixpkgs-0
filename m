From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app: fix file picker
Date: Sun, 04 Jan 2026 18:42:48 +0000
Message-ID: <476923.patch.4bfdf91fcb0b@nixpkgs.nixlore.dev>
In-Reply-To: <476923@nixpkgs.nixlore.dev>
References: <476923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476923/commits/4bfdf91fcb0b5d8efc55d9510038641ecf1a3168
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modrinth uses tauri-plugin-dialog which uses rfd to display file
pickers, however rfd only works with GTK 3.
---
 pkgs/by-name/mo/modrinth-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index 3047fe2aa192..baf52dc3f9c0 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -24,7 +24,7 @@
   pipewire,
   symlinkJoin,
   udev,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   xorg,
 }:
 
@@ -38,7 +38,7 @@ symlinkJoin {
 
   nativeBuildInputs = [
     glib
-    wrapGAppsHook4
+    wrapGAppsHook3
   ];
 
   buildInputs = [
