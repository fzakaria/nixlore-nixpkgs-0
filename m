From: =?utf-8?q?Dr=C3=A5f=C3=B8lin?= <66629792+drafolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonearm: add passthru.updateScript
Date: Mon, 11 May 2026 05:56:35 +0000
Message-ID: <518936.patch.de3c59ca011a@nixpkgs.nixlore.dev>
In-Reply-To: <518936@nixpkgs.nixlore.dev>
References: <518936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518936/commits/de3c59ca011a61403f2b0fbe01acd027b22a3e03
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tonearm/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
index d63aa6788920..11477415cccc 100644
--- a/pkgs/by-name/to/tonearm/package.nix
+++ b/pkgs/by-name/to/tonearm/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGo126Module,
+  buildGoModule,
   cairo,
   copyDesktopItems,
   fetchFromGitea,
@@ -15,7 +15,8 @@
   libsecret,
   librsvg,
   makeDesktopItem,
-  makeWrapper,
+  makeBinaryWrapper,
+  nix-update-script,
   pango,
   pkg-config,
   symlinkJoin,
@@ -38,7 +39,8 @@ let
     ];
   };
 in
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
   pname = "tonearm";
   version = "1.4.0";
   src = fetchFromGitea {
@@ -67,7 +69,7 @@ buildGo126Module (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
-    makeWrapper
+    makeBinaryWrapper
     wrapGAppsHook4
   ];
 
@@ -107,6 +109,8 @@ buildGo126Module (finalAttrs: {
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "GTK client for TIDAL written in Golang";
     homepage = "https://codeberg.org/dergs/Tonearm";
@@ -116,5 +120,6 @@ buildGo126Module (finalAttrs: {
       nilathedragon
     ];
     mainProgram = "tonearm";
+    platforms = lib.platforms.unix;
   };
 })
