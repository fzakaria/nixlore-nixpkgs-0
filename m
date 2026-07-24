From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] Update package.nix Fixed Lint check errors. (Attempt #1)
Date: Fri, 24 Jul 2026 21:08:01 +0000
Message-ID: <545388.patch.211a4e149b7c@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/211a4e149b7c983fa312e1dc6a025dd59d25a916
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 79 ++++++++++++++------------
 1 file changed, 43 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index 958bc7ef9f57..0c3a27bea929 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -1,35 +1,36 @@
-{ lib
-, stdenv
-, fetchurl
-, autoPatchelfHook
-, dpkg
-, wrapGAppsHook3
-, makeWrapper
-, glib
-, gtk3
-, webkitgtk_4_1
-, libsoup_3
-, openssl
-, zlib
-, pango
-, cairo
-, gdk-pixbuf
-, atk
-, libappindicator-gtk3
-, libx11
-, libxcomposite
-, libxdamage
-, libxext
-, libxfixes
-, libxrender
-, libxrandr
-, libxcb
-, libxkbcommon
-, libdrm
-, mesa
-, gsettings-desktop-schemas
-, fontconfig
-, at-spi2-atk
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  wrapGAppsHook3,
+  makeWrapper,
+  glib,
+  gtk3,
+  webkitgtk_4_1,
+  libsoup_3,
+  openssl,
+  zlib,
+  pango,
+  cairo,
+  gdk-pixbuf,
+  atk,
+  libappindicator-gtk3,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrender,
+  libxrandr,
+  libxcb,
+  libxkbcommon,
+  libdrm,
+  mesa,
+  gsettings-desktop-schemas,
+  fontconfig,
+  at-spi2-atk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -77,17 +78,20 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc.lib
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   unpackPhase = "dpkg-deb -x $src .";
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin $out/share $out/lib/chronicler
-    
+
     # 1. Copy the internal app files to our private lib directory
     cp -r usr/lib/chronicler/* $out/lib/chronicler/ 2>/dev/null || true
-    
-    # 2. Copy the actual binary (found in usr/bin) into our private lib
+
+    # 2. Copy the actual binary into our private lib
     cp usr/bin/chronicler $out/lib/chronicler/chronicler-bin 2>/dev/null || cp usr/bin/* $out/lib/chronicler/chronicler-bin
 
     # 3. Create a clean symlink from bin to the real binary
@@ -111,7 +115,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "A free, offline worldbuilding tool and local wiki for writers and RPG creators";
     homepage = "https://chronicler.pro/";
     license = lib.licenses.polyFormShield100;
-    maintainers = with lib.maintainers; [ enderfare frozenoverthemoon ];
+    maintainers = with lib.maintainers; [
+      enderfare
+      frozenoverthemoon
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "chronicler";
