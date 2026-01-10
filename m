From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] xorg.bdftopcf: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:17 +0000
Message-ID: <478700.patch.764214e16691@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/764214e166916c95951eb03d72e143ab835fcd63
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efont-unicode/package.nix | 6 ++++--
 pkgs/servers/x11/xorg/default.nix         | 2 --
 pkgs/servers/x11/xorg/overrides.nix       | 1 +
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ef/efont-unicode/package.nix b/pkgs/by-name/ef/efont-unicode/package.nix
index b01dfb81f8c6..ea63403eac73 100644
--- a/pkgs/by-name/ef/efont-unicode/package.nix
+++ b/pkgs/by-name/ef/efont-unicode/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libfaketime,
   xorg,
+  bdftopcf,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,12 +16,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-fT7SsYlV3dCQrf0IZfiNI1grj3ngDgr8IkWdg+f9m3M=";
   };
 
-  nativeBuildInputs = with xorg; [
+  nativeBuildInputs = [
     libfaketime
     bdftopcf
+  ] ++ (with xorg; [
     fonttosfnt
     mkfontscale
-  ];
+  ]);
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index a784e6eae156..06167e71c9df 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1,7 +1,6 @@
 # THIS IS A GENERATED FILE.  DO NOT EDIT!
 {
   lib,
-  bdftopcf,
   bitmap,
   editres,
   font-adobe-100dpi,
@@ -213,7 +212,6 @@
 self: with self; {
 
   inherit
-    bdftopcf
     bitmap
     editres
     fonttosfnt
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index ee419ee7f723..60e5733d2c99 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -104,6 +104,7 @@ self: super:
 // lib.optionalAttrs config.allowAliases {
   # keep-sorted start
   appres = lib.warnOnInstantiate "appres has been removed from xorg namespace, use pkgs.appres instead" pkgs.appres; # added 2026-01-10
+  bdftopcf = lib.warnOnInstantiate "bdftopcf has been removed from xorg namespace, use pkgs.bdftopcf instead" pkgs.bdftopcf; # added 2026-01-10
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
   libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
