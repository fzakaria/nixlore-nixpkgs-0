From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastmail-desktop: don't patchelf libvips, set LD_LIBRARY_PATH instead
Date: Thu, 23 Jul 2026 08:39:00 +0000
Message-ID: <544808.patch.05f5f21c4308@nixpkgs.nixlore.dev>
In-Reply-To: <544808@nixpkgs.nixlore.dev>
References: <544808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544808/commits/05f5f21c4308eef4e53ac5a56cbb426afd8ca37b
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the .so rpath is self-contained, so patchelfing it would break it,
leading to electron segfaulting.
---
 pkgs/by-name/fa/fastmail-desktop/linux.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 9afe064bd018..be76d141a3df 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -4,19 +4,17 @@
   src,
   passthru,
   meta,
-  stdenvNoCC,
+  lib,
+  stdenv,
   appimageTools,
   asar,
-  autoPatchelfHook,
   makeWrapper,
   electron,
-  libgcc,
-  vips,
 }:
 let
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version passthru;
 
   dontUnpack = true;
@@ -26,15 +24,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     asar
-    autoPatchelfHook
     makeWrapper
   ];
 
-  buildInputs = [
-    libgcc
-    vips
-  ];
-
   installPhase = ''
     runHook preInstall
 
@@ -59,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper "${electron}/bin/electron" "$out/bin/fastmail" \
       --add-flags "$out/opt/fastmail/app.asar.unpacked" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]}" \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
 
