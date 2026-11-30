From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kmscon: 10.1.2 -> 10.1.2-unstable-2026-11-27
Date: Mon, 30 Nov 2026 05:24:18 +0000
Message-ID: <595389.patch.897c1c1e481f@nixpkgs.nixlore.dev>
In-Reply-To: <595389@nixpkgs.nixlore.dev>
References: <595389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595389/commits/897c1c1e481f0e154a9b4aa89e76e35129e2a58b
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix | 35 +++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 42ea8d1fd883..9f5a08a79a62 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -2,9 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   meson,
-  libtsm,
   systemdLibs,
   libxkbcommon,
   libdrm,
@@ -13,6 +11,9 @@
   freetype,
   fontconfig,
   zlib,
+  rustPlatform,
+  cargo,
+  rustc,
   pango,
   pkg-config,
   docbook_xsl,
@@ -23,6 +24,7 @@
   libgbm,
   seatd,
   dbus,
+  pam,
   ninja,
   check,
   bash,
@@ -33,13 +35,23 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "10.1.2";
+  version = "10.1.2-unstable-2026-11-27";
 
   src = fetchFromGitHub {
     owner = "kmscon";
     repo = "kmscon";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-qW2g3Xh9DVe6kNs/vKp3AKsbsPUf4agJjDBgA78XT40=";
+    # tag = "v${finalAttrs.version}";
+    rev = "5abbc3d5dba90b5e33f5276db716c319134c4943";
+    hash = "sha256-4yVbDSyTl5X1g4CvcrojHB7wtG5K1pxMaeas01fXv20=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    hash = "sha256-Rk693whXfIS71A5Xg+kodQNILr0bf9Dnta0rq94iulg=";
   };
 
   strictDeps = true;
@@ -50,10 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libGLU
     libGL
     libdrm
-    libtsm
     libxkbcommon
     freetype
     fontconfig
@@ -63,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgbm
     seatd
     dbus
+    pam
     check
     # Needed for autoPatchShebangs when strictDeps = true
     bash
@@ -78,6 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     ncurses
     zlib
+    rustc
   ];
 
   outputs = [
@@ -85,11 +97,14 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  mesonFlags = [ (lib.mesonEnable "libseat" true) ];
+  mesonFlags = [
+    (lib.mesonEnable "libseat" true)
+    (lib.mesonEnable "dracut" false)
+  ];
 
   env = {
     PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
-    DESTDIR = "/";
+    MESON_PACKAGE_CACHE_DIR = "${finalAttrs.cargoDeps}/source-registry-0";
   };
 
   postPatch = ''
@@ -110,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "KMS/DRM based System Console";
     mainProgram = "kmscon";
     homepage = "https://www.freedesktop.org/wiki/Software/kmscon/";
-    changelog = "https://github.com/kmscon/kmscon/releases/tag/v${finalAttrs.version}";
+    # changelog = "https://github.com/kmscon/kmscon/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       lgpl21Plus
