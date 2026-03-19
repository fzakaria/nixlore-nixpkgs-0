From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_041/100]_gnome-session:_49.2_=E2=86=92_50.0?=
Date: Thu, 19 Mar 2026 11:26:25 +0000
Message-ID: <501286.patch.6653100c178c@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/6653100c178ceb313bd02f5104c70b038aa842ec
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-session/-/compare/49.2...50.0
---
 pkgs/by-name/gn/gnome-session/package.nix | 26 ++++-------------------
 1 file changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index bcb2f7e15e56..f1f41e7ea312 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -8,33 +8,26 @@
   pkg-config,
   gnome,
   gobject-introspection,
-  adwaita-icon-theme,
   glib,
-  gtk4,
   gsettings-desktop-schemas,
   gnome-desktop,
   gnome-settings-daemon,
   gnome-shell,
   dbus,
-  json-glib,
-  libice,
   xmlto,
   docbook_xsl,
   docbook_xml_dtd_45,
-  python3,
   libxslt,
   gettext,
   systemd,
-  xtrans,
-  libepoxy,
   gnome-session-ctl,
-  wrapGAppsHook4,
+  wrapGAppsNoGuiHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-session";
   # Also bump ./ctl.nix when bumping major version.
-  version = "49.2";
+  version = "50.0";
 
   outputs = [
     "out"
@@ -43,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-session/${lib.versions.major finalAttrs.version}/gnome-session-${finalAttrs.version}.tar.xz";
-    hash = "sha256-/NtPRdamDYTp7K4eN0C6tuVbqwy0ng+zgoDps486hIU=";
+    hash = "sha256-vncIzZ0mDhrBg4FTE9u2ILGHbq1bo5zn6i5tx629ckY=";
   };
 
   patches = [
@@ -61,29 +54,19 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     docbook_xsl
     docbook_xml_dtd_45
-    python3
     dbus # for DTD
-    wrapGAppsHook4
+    wrapGAppsNoGuiHook
   ];
 
   buildInputs = [
     glib
-    gtk4
-    libice
     gnome-desktop
-    json-glib
-    xtrans
-    adwaita-icon-theme
     gnome-settings-daemon
     gsettings-desktop-schemas
     systemd
-    libepoxy
   ];
 
   postPatch = ''
-    chmod +x meson_post_install.py # patchShebangs requires executable file
-    patchShebangs meson_post_install.py
-
     # Use our provided `gnome-session-ctl`
     original="@libexecdir@/gnome-session-ctl"
     replacement="${gnome-session-ctl}/libexec/gnome-session-ctl"
@@ -99,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir $sessions
     moveToOutput share/wayland-sessions "$sessions"
-    moveToOutput share/xsessions "$sessions"
 
     # Our provided one is being used
     rm -rf $out/libexec/gnome-session-ctl
