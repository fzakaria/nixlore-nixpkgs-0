From: =?utf-8?q?Marco_K=C3=B6pcke?= <marco.koepcke@tudock.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-settings-daemon: sort parameters and inputs
Date: Wed, 05 Aug 2026 11:41:41 +0000
Message-ID: <549502.patch.05f0d0d03ffb@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502/commits/05f0d0d03ffb1c3d4e63fc83e605b53ba8fad814
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-settings-daemon/package.nix      | 92 +++++++++----------
 1 file changed, 46 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index 3357dd14924f..f6f5719a577f 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -1,43 +1,43 @@
 {
-  stdenv,
-  lib,
-  replaceVars,
-  fetchpatch,
+  alsa-lib,
   buildPackages,
+  colord,
+  docbook-xsl-nons,
+  fetchpatch,
   fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gnome,
-  perl,
+  gcr_4,
+  geoclue2,
+  geocode-glib_2,
   gettext,
   glib,
-  libnotify,
-  libgnomekbd,
-  libpulseaudio,
-  alsa-lib,
-  libcanberra,
-  upower,
-  colord,
-  libgweather,
-  polkit,
+  gnome,
+  gnome-desktop,
+  gnome-session-ctl,
   gsettings-desktop-schemas,
-  geoclue2,
-  systemd,
+  lib,
+  libcanberra,
+  libgnomekbd,
   libgudev,
-  libxslt,
+  libgweather,
+  libnotify,
+  libpulseaudio,
   libxml2,
+  libxslt,
+  meson,
   modemmanager,
   networkmanager,
-  gnome-desktop,
-  geocode-glib_2,
-  docbook-xsl-nons,
-  wrapGAppsNoGuiHook,
+  ninja,
+  perl,
+  pkg-config,
+  polkit,
   python3,
+  replaceVars,
+  stdenv,
+  systemd,
   tzdata,
-  gcr_4,
-  gnome-session-ctl,
   udevCheckHook,
+  upower,
+  wrapGAppsNoGuiHook,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
@@ -65,39 +65,39 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    perl
+    docbook-xsl-nons
     gettext
     glib
     libxml2
     libxslt
-    docbook-xsl-nons
-    wrapGAppsNoGuiHook
+    meson
+    ninja
+    perl
+    pkg-config
     python3
     udevCheckHook
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
+    alsa-lib
+    colord
+    gcr_4
+    geoclue2
+    geocode-glib_2
     glib
-    gsettings-desktop-schemas
-    modemmanager
-    networkmanager
-    libnotify
-    libgnomekbd # for org.gnome.libgnomekbd.keyboard schema
     gnome-desktop
-    libpulseaudio
-    alsa-lib
+    gsettings-desktop-schemas
     libcanberra
-    upower
-    colord
+    libgnomekbd # for org.gnome.libgnomekbd.keyboard schema
+    libgudev
     libgweather
+    libnotify
+    libpulseaudio
+    modemmanager
+    networkmanager
     polkit
-    geocode-glib_2
-    geoclue2
-    libgudev
-    gcr_4
+    upower
   ]
   ++ lib.optionals withSystemd [
     systemd
