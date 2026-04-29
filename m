From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastmail-desktop: remove LD_LIBRARY_PATH and musl dependenciess
Date: Wed, 29 Apr 2026 10:41:54 +0000
Message-ID: <514707.patch.aa01b3223683@nixpkgs.nixlore.dev>
In-Reply-To: <514707@nixpkgs.nixlore.dev>
References: <514707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514707/commits/aa01b322368362e36b73b163f75a9d0f4130561a
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6cdd1cc34a7f7ee415242a07faeb8333563a443)
---
 pkgs/by-name/fa/fastmail-desktop/linux.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 5d4c80f3e154..98f354809842 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -4,18 +4,13 @@
   src,
   passthru,
   meta,
-  lib,
   stdenvNoCC,
   appimageTools,
   asar,
   autoPatchelfHook,
   makeWrapper,
   electron,
-  libXScrnSaver,
-  libXtst,
-  libappindicator,
   libgcc,
-  musl,
   vips,
 }:
 let
@@ -37,16 +32,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libgcc
-    musl
     vips
   ];
 
-  libPath = lib.makeLibraryPath [
-    libXScrnSaver
-    libXtst
-    libappindicator
-  ];
-
   installPhase = ''
     runHook preInstall
 
@@ -71,13 +59,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     makeWrapper "${electron}/bin/electron" "$out/bin/fastmail" \
       --add-flags "$out/opt/fastmail/app.asar.unpacked" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-      --prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/opt/fastmail \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
 
     runHook postInstall
   '';
 
+  # remove musl-libc dependencies before the autoPatchelfHook
+  preFixup = ''
+    rm -r "$out/opt/fastmail/app.asar.unpacked/node_modules/@img/"{sharp-linuxmusl-x64,sharp-libvips-linuxmusl-x64}
+  '';
+
   meta = meta // {
     mainProgram = "fastmail";
   };
