From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] exercise-timer: fix dependencies
Date: Sun, 29 Mar 2026 10:56:41 +0000
Message-ID: <504662.patch.0200c3248165@nixpkgs.nixlore.dev>
In-Reply-To: <504662@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662/commits/0200c324816532de9203178d7d414abc15f14d53
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust is no longer needed as the app was rewritten in Vala and GStreamer
is needed for sound.

(cherry picked from commit 8a1e6644f518e61e0050b2c1ddca28b65eaeb5a5)
---
 pkgs/by-name/ex/exercise-timer/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
index d7068ec8d015..a5f0e5745d60 100644
--- a/pkgs/by-name/ex/exercise-timer/package.nix
+++ b/pkgs/by-name/ex/exercise-timer/package.nix
@@ -1,24 +1,21 @@
 {
   lib,
   stdenv,
-  alsa-lib,
   appstream-glib,
   blueprint-compiler,
-  cargo,
   desktop-file-utils,
   fetchFromGitHub,
-  json-glib,
   glib,
+  gst_all_1,
   gtk4,
+  json-glib,
   libadwaita,
   meson,
   ninja,
   nix-update-script,
   pkg-config,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook4,
   vala,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,20 +33,20 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     appstream-glib
     blueprint-compiler
-    cargo
     desktop-file-utils
     glib
     gtk4
     meson
     ninja
     pkg-config
-    rustc
     wrapGAppsHook4
     vala
   ];
 
   buildInputs = [
-    alsa-lib
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
     json-glib
     libadwaita
   ];
