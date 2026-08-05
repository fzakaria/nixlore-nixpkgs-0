From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome-settings-daemon: cleanup dependencies
Date: Wed, 05 Aug 2026 11:41:42 +0000
Message-ID: <549502.patch.a8421b0ee8e5@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502/commits/a8421b0ee8e54df96e98f47e2150eda7b84db217
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-settings-daemon/package.nix      | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index f6f5719a577f..02614ebf1024 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -1,10 +1,11 @@
 {
   alsa-lib,
+  bashNonInteractive,
   buildPackages,
   colord,
-  docbook-xsl-nons,
-  fetchpatch,
+  cups,
   fetchurl,
+  fontconfig,
   gcr_4,
   geoclue2,
   geocode-glib_2,
@@ -16,13 +17,12 @@
   gsettings-desktop-schemas,
   lib,
   libcanberra,
-  libgnomekbd,
   libgudev,
   libgweather,
   libnotify,
   libpulseaudio,
-  libxml2,
-  libxslt,
+  libx11,
+  libxfixes,
   meson,
   modemmanager,
   networkmanager,
@@ -30,7 +30,6 @@
   perl,
   pkg-config,
   polkit,
-  python3,
   replaceVars,
   stdenv,
   systemd,
@@ -45,6 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-settings-daemon";
   version = "50.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-settings-daemon/${lib.versions.major finalAttrs.version}/gnome-settings-daemon-${finalAttrs.version}.tar.xz";
     hash = "sha256-3SyXMJFPDs7KAindiowpQKV93rCAJDRVjUsWTXnP4Fw=";
@@ -65,23 +67,22 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    docbook-xsl-nons
     gettext
     glib
-    libxml2
-    libxslt
     meson
     ninja
     perl
     pkg-config
-    python3
     udevCheckHook
     wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
     alsa-lib
+    bashNonInteractive
     colord
+    cups
+    fontconfig
     gcr_4
     geoclue2
     geocode-glib_2
@@ -89,11 +90,12 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-desktop
     gsettings-desktop-schemas
     libcanberra
-    libgnomekbd # for org.gnome.libgnomekbd.keyboard schema
     libgudev
     libgweather
     libnotify
     libpulseaudio
+    libx11
+    libxfixes
     modemmanager
     networkmanager
     polkit
