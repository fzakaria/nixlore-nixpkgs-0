From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] fontutil: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:09 +0000
Message-ID: <486994.patch.933109d459d2@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/933109d459d2ecf96a7aa2d4eab9e6f78ec7afcb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix                  | 4 ++--
 pkgs/by-name/xo/xorg-server/package.nix             | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                | 4 ++--
 pkgs/top-level/aliases.nix                          | 1 +
 pkgs/top-level/all-packages.nix                     | 1 -
 6 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
index 44a61008c9a3..92a9b9d38ee5 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
@@ -3,7 +3,7 @@
   stdenv,
   autoreconfHook,
   dockapps-sources,
-  fontutil,
+  font-util,
   libX11,
   libXext,
   libXpm,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libX11
     libXext
     libXpm
-    fontutil
+    font-util
     mkfontdir
   ];
 
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index b67513d0cc9e..331274f75466 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -7,7 +7,7 @@
   dbus,
   dri-pkgconfig-stub,
   libepoxy,
-  fontutil,
+  font-util,
   libGL,
   libX11,
   libXau,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalPackages: rec {
     dbus
     dri-pkgconfig-stub
     libepoxy
-    fontutil
+    font-util
     libGL
     libX11
     libXau
diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 03119738d6fb..b496850c5e00 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -11,7 +11,7 @@
   # deps
   dbus,
   dri-pkgconfig-stub,
-  fontutil,
+  font-util,
   libdrm,
   libepoxy,
   libgbm,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fontutil
+    font-util
     libx11
     libxau
     libxcb
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index f8016df2eb22..9fd0ce1a8601 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -4,7 +4,7 @@
   bash,
   libepoxy,
   fetchurl,
-  fontutil,
+  font-util,
   lib,
   libdecor,
   libgbm,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     libgbm
     libepoxy
     libei
-    fontutil
+    font-util
     libGL
     libGLU
     libX11
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 19603a24534e..7cc746394295 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -702,6 +702,7 @@ mapAliases {
   fontscreencyrillic = font-screen-cyrillic; # Added 2026-01-19
   fontsonymisc = font-sony-misc; # Added 2026-01-19
   fontsunmisc = font-sun-misc; # Added 2026-01-19
+  fontutil = font-util; # Added 2026-02-04
   fontwinitzkicyrillic = font-winitzki-cyrillic; # Added 2026-01-19
   fontxfree86type1 = font-xfree86-type1; # Added 2026-01-19
   forceSystem = warnAlias "forceSystem is deprecated in favour of explicitly importing Nixpkgs" (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 671dcdd2f898..c87001c26e12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8822,7 +8822,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  fontutil = font-util;
   libAppleWM = libapplewm;
   libFS = libfs;
   libICE = libice;
