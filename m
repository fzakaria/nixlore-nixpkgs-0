From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] ddd: 3.4.0 -> 3.5.0
Date: Thu, 10 Dec 2026 17:37:10 +0000
Message-ID: <600436.patch.b593abf98068@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/b593abf98068756fb5e16185f6050141942d4e48
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddd/package.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index e870f0d26220..b81cf6ec9663 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -2,39 +2,47 @@
   lib,
   stdenv,
   fetchurl,
-  imagemagick,
+  fontconfig,
+  libxaw,
   desktopToDarwinBundle,
   motif,
   ncurses,
   libx11,
+  libxext,
+  libxft,
+  libxpm,
   libxt,
+  tinyxml-2,
   gdb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddd";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "mirror://gnu/ddd/ddd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XUy8iguwRYVDhm1nkwjFOj7wZuQC/loZGOGWmKPTWA8=";
+    hash = "sha256-RYqgWPayh718N0Obu5tu7waN2uxwRvNOE+28F1JFak4=";
   };
 
   postPatch = ''
-    substituteInPlace ddd/Ddd.in \
+    substituteInPlace ddd/x11/Ddd.in \
       --replace-fail 'debuggerCommand:' 'debuggerCommand: ${gdb}/bin/gdb'
   '';
 
-  nativeBuildInputs = [
-    imagemagick
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
+    fontconfig
+    libxaw
     motif
     ncurses
     libx11
+    libxext
+    libxft
+    libxpm
     libxt
+    tinyxml-2
   ];
 
   # ioctl is not found without this flag. fixed in next release
@@ -54,8 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mv $out/bin/dddexe $out/bin/ddd
-    convert icons/ddd.xbm ddd.png
-    install -D ddd.png $out/share/icons/hicolor/48x48/apps/ddd.png
+    install -D icons/ddd.png $out/share/icons/hicolor/48x48/apps/ddd.png
   '';
 
   meta = {
