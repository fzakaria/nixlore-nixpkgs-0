From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setxkbmap: 1.3.4 -> 1.3.5
Date: Sun, 18 Oct 2026 08:22:47 +0000
Message-ID: <575523.patch.f8e9d7777171@nixpkgs.nixlore.dev>
In-Reply-To: <575523@nixpkgs.nixlore.dev>
References: <575523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575523/commits/f8e9d7777171812f831c80f20e5ec8e9d332af34
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with meson, as the old TODO asked. Upstream ships meson.build.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/se/setxkbmap/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
index 0b487e787508..9868a687bae3 100644
--- a/pkgs/by-name/se/setxkbmap/package.nix
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -1,11 +1,10 @@
-# TODO: replace build system with meson next update
 {
   lib,
   stdenv,
   fetchFromGitLab,
+  meson,
+  ninja,
   pkg-config,
-  util-macros,
-  autoreconfHook,
   libx11,
   libxkbfile,
   libxrandr,
@@ -14,7 +13,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "setxkbmap";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -22,15 +21,15 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "setxkbmap";
     tag = "setxkbmap-${finalAttrs.version}";
-    hash = "sha256-eEh1rifV+XY5RuKbA3Rgn9vmQPnyWvSae/m5lZA3FGE=";
+    hash = "sha256-KH9AHiPL6OqsYjRUga8pkzKee/sG3dwNF3e8VXMx6Es=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
-    util-macros
-    autoreconfHook
   ];
 
   buildInputs = [
@@ -39,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
   ];
 
-  configureFlags = [ "--with-xkb-config-root=${xkeyboard-config}/etc/X11/xkb" ];
+  mesonFlags = [ (lib.mesonOption "xkb-config-root" "${xkeyboard-config}/etc/X11/xkb") ];
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=setxkbmap-(.*)" ]; };
 
