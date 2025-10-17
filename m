From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yelp: 32.3 -> 49.0
Date: Fri, 17 Oct 2025 21:29:09 +0000
Message-ID: <453048.patch.a0a5ea22b989@nixpkgs.nixlore.dev>
In-Reply-To: <453048@nixpkgs.nixlore.dev>
References: <453048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453048/commits/a0a5ea22b989fbfa323d71d0c8a4bb658564acf0
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yelp/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ye/yelp/package.nix b/pkgs/by-name/ye/yelp/package.nix
index ca376a4359f5..c6ca053a8d65 100644
--- a/pkgs/by-name/ye/yelp/package.nix
+++ b/pkgs/by-name/ye/yelp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  desktop-file-utils,
   gettext,
   itstool,
   meson,
@@ -11,11 +12,12 @@
   bzip2,
   glib,
   gtk3,
+  libadwaita,
   libhandy,
   libxml2,
   libxslt,
   sqlite,
-  webkitgtk_4_1,
+  webkitgtk_6_0,
   xz,
   yelp-xsl,
   gnome,
@@ -23,14 +25,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "yelp";
-  version = "42.3";
+  version = "49.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/yelp/${lib.versions.major finalAttrs.version}/yelp-${finalAttrs.version}.tar.xz";
-    hash = "sha256-JszEImeanmp6OqCD2Q/Ns0f18jAL4+AUMaMNDN0qiaM=";
+    hash = "sha256-5mFOCx9Lpf57jRSb3UJnPwMGVvvc1zaumGBxkZfGNFc=";
   };
 
   nativeBuildInputs = [
+    desktop-file-utils # update-desktop-database
     gettext
     itstool
     meson
@@ -43,11 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     glib
     gtk3
+    libadwaita
     libhandy
     libxml2
     libxslt
     sqlite
-    webkitgtk_4_1
+    webkitgtk_6_0
     xz
     yelp-xsl
   ];
