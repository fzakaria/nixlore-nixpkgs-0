From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] font-{{screen,winitzki}-cyrillic,{schumacher,sony,sun}-misc,xfree86-type1}: move font from $out/lib to $out/share
Date: Sat, 30 Aug 2025 20:03:26 +0000
Message-ID: <438711.patch.45169f4be17f@nixpkgs.nixlore.dev>
In-Reply-To: <438711@nixpkgs.nixlore.dev>
References: <438711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438711/commits/45169f4be17f933977fe9ca9d9f3828af9ac4deb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for font-xfree86-type1 this fixes xorg nixos module accordingly
---
 nixos/modules/services/x11/xserver.nix             | 2 +-
 pkgs/by-name/fo/font-schumacher-misc/package.nix   | 2 +-
 pkgs/by-name/fo/font-screen-cyrillic/package.nix   | 2 --
 pkgs/by-name/fo/font-sony-misc/package.nix         | 2 --
 pkgs/by-name/fo/font-sun-misc/package.nix          | 2 --
 pkgs/by-name/fo/font-winitzki-cyrillic/package.nix | 2 --
 pkgs/by-name/fo/font-xfree86-type1/package.nix     | 2 --
 7 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index e90d51b19ffe..6be128f69f28 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -177,7 +177,7 @@ let
     {
       postInstall = ''
         alias='cursor -xfree86-cursor-medium-r-normal--0-${sizeString}-0-0-p-0-adobe-fontspecific'
-        echo "$alias" > $out/lib/X11/fonts/Type1/fonts.alias
+        echo "$alias" > $out/share/fonts/X11/Type1/fonts.alias
       '';
     }
   );
diff --git a/pkgs/by-name/fo/font-schumacher-misc/package.nix b/pkgs/by-name/fo/font-schumacher-misc/package.nix
index 3b1534196914..c83b593c16aa 100644
--- a/pkgs/by-name/fo/font-schumacher-misc/package.nix
+++ b/pkgs/by-name/fo/font-schumacher-misc/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ font-util ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
+  configureFlags = [ "--with-fontrootdir=$(out)/share/fonts/X11" ];
 
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
diff --git a/pkgs/by-name/fo/font-screen-cyrillic/package.nix b/pkgs/by-name/fo/font-screen-cyrillic/package.nix
index 217fab306ea7..bea6992d9b24 100644
--- a/pkgs/by-name/fo/font-screen-cyrillic/package.nix
+++ b/pkgs/by-name/fo/font-screen-cyrillic/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-sony-misc/package.nix b/pkgs/by-name/fo/font-sony-misc/package.nix
index 6c9341b855bf..8562279b8678 100644
--- a/pkgs/by-name/fo/font-sony-misc/package.nix
+++ b/pkgs/by-name/fo/font-sony-misc/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-sun-misc/package.nix b/pkgs/by-name/fo/font-sun-misc/package.nix
index 25d701a489b0..bc8eb50a71c5 100644
--- a/pkgs/by-name/fo/font-sun-misc/package.nix
+++ b/pkgs/by-name/fo/font-sun-misc/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-winitzki-cyrillic/package.nix b/pkgs/by-name/fo/font-winitzki-cyrillic/package.nix
index 65a6b6e97d5f..efbee8e3633e 100644
--- a/pkgs/by-name/fo/font-winitzki-cyrillic/package.nix
+++ b/pkgs/by-name/fo/font-winitzki-cyrillic/package.nix
@@ -22,8 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
   ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
diff --git a/pkgs/by-name/fo/font-xfree86-type1/package.nix b/pkgs/by-name/fo/font-xfree86-type1/package.nix
index acb1a3167b05..6d8e451f8594 100644
--- a/pkgs/by-name/fo/font-xfree86-type1/package.nix
+++ b/pkgs/by-name/fo/font-xfree86-type1/package.nix
@@ -18,8 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ mkfontscale ];
 
-  configureFlags = [ "--with-fontrootdir=$(out)/lib/X11/fonts" ];
-
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
