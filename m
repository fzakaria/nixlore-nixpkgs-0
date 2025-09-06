From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_063/100]_gnome-settings-daemon:_48.1_=E2=86=92_49.rc?=
Date: Sat, 06 Sep 2025 17:35:27 +0000
Message-ID: <440720.patch.c2a2645ab053@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/c2a2645ab053329dad39a705f1627a63148b0313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/compare/48.1...49.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 .../gn/gnome-settings-daemon/package.nix      | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index 11d273c81492..3dcb8a7abb95 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -10,13 +10,12 @@
   gnome,
   perl,
   gettext,
-  gtk3,
   glib,
   libnotify,
   libgnomekbd,
   libpulseaudio,
   alsa-lib,
-  libcanberra-gtk3,
+  libcanberra,
   upower,
   colord,
   libgweather,
@@ -25,15 +24,14 @@
   geoclue2,
   systemd,
   libgudev,
-  libwacom,
   libxslt,
   libxml2,
   modemmanager,
   networkmanager,
   gnome-desktop,
   geocode-glib_2,
-  docbook_xsl,
-  wrapGAppsHook3,
+  docbook-xsl-nons,
+  wrapGAppsNoGuiHook,
   python3,
   tzdata,
   gcr_4,
@@ -44,11 +42,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-settings-daemon";
-  version = "48.1";
+  version = "49.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-settings-daemon/${lib.versions.major finalAttrs.version}/gnome-settings-daemon-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OGCi6iFNy8tmAK56HjNYpTiSFQh7w+SkfO4/h7ruBi4=";
+    hash = "sha256-p/eJy5lZZfamZBKrUTkGTuRblwHTpCNQ/i5amP9oPAI=";
   };
 
   patches = [
@@ -74,14 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libxml2
     libxslt
-    docbook_xsl
-    wrapGAppsHook3
+    docbook-xsl-nons
+    wrapGAppsNoGuiHook
     python3
     udevCheckHook
   ];
 
   buildInputs = [
-    gtk3
     glib
     gsettings-desktop-schemas
     modemmanager
@@ -91,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-desktop
     libpulseaudio
     alsa-lib
-    libcanberra-gtk3
+    libcanberra
     upower
     colord
     libgweather
@@ -99,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
     geocode-glib_2
     geoclue2
     libgudev
-    libwacom
     gcr_4
   ]
   ++ lib.optionals withSystemd [
