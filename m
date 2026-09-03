From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] gdm: 50.2 -> 51.rc
Date: Thu, 03 Sep 2026 11:48:46 +0000
Message-ID: <559510.patch.e586e0a6cfdc@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/e586e0a6cfdcf9c69fe10321adee32c7fb737d01
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gdm/-/compare/50.2...51.rc
---
 pkgs/by-name/gd/gdm/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index ca207b294483..77993818dc59 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -12,12 +12,10 @@
   itstool,
   accountsservice,
   libx11,
-  libxdmcp,
-  libxcb,
+  libxau,
   gnome,
   systemd,
   dconf,
-  gtk3,
   pam,
   libgudev,
   libselinux,
@@ -44,7 +42,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdm";
-  version = "50.2";
+  version = "51.rc";
 
   outputs = [
     "out"
@@ -53,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ikZ55Hzd/osKG9nTg2BC3raPs+Gw5+Yt/QYx3FtvxUE=";
+    hash = "sha256-oe20nWbQIldZfmtJ3hMW7mfuPMGdjcRkbVTBfHrhnbo=";
   };
 
   mesonFlags = [
@@ -83,11 +81,9 @@ stdenv.mkDerivation (finalAttrs: {
     audit
     glib
     json-glib
-    gtk3
     keyutils
     libx11
-    libxdmcp
-    libxcb
+    libxau
     libgudev
     libselinux
     pam
