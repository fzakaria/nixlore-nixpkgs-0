From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nwjs: sort inputs
Date: Sun, 27 Sep 2026 18:28:35 +0000
Message-ID: <567589.patch.d17290da4668@nixpkgs.nixlore.dev>
In-Reply-To: <567589@nixpkgs.nixlore.dev>
References: <567589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567589/commits/d17290da46681f9221fc257de087843b944bb7fd
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 69 ++++++++++++++++++--------------
 1 file changed, 39 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index e38849651cac..a1261e82f52a 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -1,56 +1,62 @@
 {
+  lib,
+  stdenv,
+  fetchurl,
+
+  # build-time
+  autoPatchelfHook,
+  buildPackages,
+
+  # run-time
   alsa-lib,
   at-spi2-core,
   atk,
-  autoPatchelfHook,
   buildEnv,
-  buildPackages,
   cairo,
   cups,
   dbus,
   expat,
-  fetchurl,
   ffmpeg,
   fontconfig,
   freetype,
   gdk-pixbuf,
   glib,
   gtk3,
-  lib,
+  libGL,
   libcap,
   libdrm,
-  libGL,
+  libgbm,
   libnotify,
   libuuid,
+  libx11,
   libxcb,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
   libxkbcommon,
-  libgbm,
+  libxrandr,
+  libxrender,
+  libxscrnsaver,
+  libxshmfence,
+  libxtst,
   nspr,
   nss,
   pango,
-  sdk ? false,
   sqlite,
-  stdenv,
   systemd,
   udev,
-  libxtst,
-  libxscrnsaver,
-  libxrender,
-  libxrandr,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  libxcursor,
-  libxcomposite,
-  libx11,
-  libxshmfence,
 
   # update script
   writeShellApplication,
   common-updater-scripts,
   curl,
   jq,
+
+  # options
+  sdk ? false,
 }:
 
 let
@@ -69,27 +75,27 @@ let
       gdk-pixbuf
       glib
       gtk3
+      libGL
       libcap
       libdrm
-      libGL
-      libnotify
-      libxkbcommon
       libgbm
-      nspr
-      nss
-      pango
+      libnotify
       libx11
-      libxscrnsaver
       libxcomposite
       libxcursor
       libxdamage
       libxext
       libxfixes
       libxi
+      libxkbcommon
       libxrandr
       libxrender
-      libxtst
+      libxscrnsaver
       libxshmfence
+      libxtst
+      nspr
+      nss
+      pango
       # libnw-specific (not chromium dependencies)
       ffmpeg
       libxcb
@@ -131,11 +137,14 @@ stdenv.mkDerivation (finalAttrs: {
     (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
   ];
 
-  buildInputs = [ nwEnv ];
+  buildInputs = [
+    nwEnv
+  ];
+
   appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [
     nwEnv
-    stdenv.cc.libc
     stdenv.cc.cc
+    stdenv.cc.libc
   ];
 
   preFixup = ''
