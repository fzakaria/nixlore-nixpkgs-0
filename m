From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] gnome-shell: 50.4 -> 51.rc
Date: Thu, 03 Sep 2026 11:49:06 +0000
Message-ID: <559510.patch.1a2ce25f40fc@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/1a2ce25f40fceac09f33f66f9e29f33cee46638a
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/50.4...51.rc
---
 .../gn/gnome-shell/greeter-logo-size.patch    | 12 +++++-----
 pkgs/by-name/gn/gnome-shell/package.nix       | 24 ++++++++++---------
 2 files changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-shell/greeter-logo-size.patch b/pkgs/by-name/gn/gnome-shell/greeter-logo-size.patch
index 93965a475216..89142594f667 100644
--- a/pkgs/by-name/gn/gnome-shell/greeter-logo-size.patch
+++ b/pkgs/by-name/gn/gnome-shell/greeter-logo-size.patch
@@ -2,15 +2,15 @@ diff --git a/js/gdm/loginDialog.js b/js/gdm/loginDialog.js
 index 28db1a9de..805b686bf 100644
 --- a/js/gdm/loginDialog.js
 +++ b/js/gdm/loginDialog.js
-@@ -46,6 +46,7 @@ const _FADE_ANIMATION_TIME = 250;
- const _SCROLL_ANIMATION_TIME = 500;
- const _TIMED_LOGIN_IDLE_THRESHOLD = 5.0;
+@@ -52,6 +52,7 @@
  const _CONFLICTING_SESSION_DIALOG_TIMEOUT = 60;
+ const _PRIMARY_LOGIN_METHOD_SECTION_NAME = _('Login Options');
+ const _SESSION_TYPE_SECTION_NAME = _('Session Type');
 +const _LOGO_ICON_HEIGHT = 48;
  
- export const UserListItem = GObject.registerClass({
-     Signals: {'activate': {}},
-@@ -908,7 +909,7 @@ export const LoginDialog = GObject.registerClass({
+ const N_A11Y_MENU_COLUMNS = 2;
+ 
+@@ -957,7 +958,7 @@
              const scaleFactor = St.ThemeContext.get_for_stage(global.stage).scale_factor;
              const texture = this._textureCache.load_file_async(
                  this._logoFile,
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 5e43836fbfa1..7ffdb744f407 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -24,7 +24,6 @@
   librsvg,
   webp-pixbuf-loader,
   geoclue2,
-  desktop-file-utils,
   libpulseaudio,
   libical,
   gobject-introspection,
@@ -39,7 +38,6 @@
   libnma-gtk4,
   gnome-desktop,
   gsettings-desktop-schemas,
-  gnome-keyring,
   glib,
   gjs,
   mutter,
@@ -49,6 +47,7 @@
   sassc,
   systemd,
   pipewire,
+  libgudev,
   gst_all_1,
   adwaita-icon-theme,
   glycin-loaders,
@@ -66,6 +65,8 @@
   libsoup_3,
   libxml2,
   webkitgtk_6_0,
+  cairo,
+  libglycin,
 }:
 
 let
@@ -73,7 +74,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-shell";
-  version = "50.4";
+  version = "51.rc";
 
   outputs = [
     "out"
@@ -82,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major finalAttrs.version}/gnome-shell-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xTGTlTnbMWpBrvI2cDcKvRMw0yVPhLyw+fTa5dbjYs8=";
+    hash = "sha256-uxjNSkxXruWxqjImDYiGm8GKqb8kA8bTR02SYZSeOVI=";
   };
 
   patches = [
@@ -108,10 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Reverts https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1101
     ./greeter-logo-size.patch
 
-    # Work around failing fingerprint auth
+    # Fixes build: https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/4384
     (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/gnome-shell/raw/dcd112d9708954187e7490564c2229d82ba5326f/f/0001-gdm-Work-around-failing-fingerprint-auth.patch";
-      hash = "sha256-mgXty5HhiwUO1UV3/eDgWtauQKM0cRFQ0U7uocST25s=";
+      url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/commit/877b7dd14fa36a1b3810034bdfd05425be2e1817.patch";
+      hash = "sha256-klScQaVL71eJzmbzMGAKpc5HtnDFc3074MjeMP1ie6Y=";
     })
   ];
 
@@ -124,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     gi-docgen
     wrapGAppsHook4
     sassc
-    desktop-file-utils
     libxslt.bin
     gobject-introspection
   ];
@@ -132,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     systemd
     gsettings-desktop-schemas
-    gnome-keyring
     glib
     gcr_4
     accountsservice
@@ -166,6 +165,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     libsoup_3
     libxml2
+    cairo
+    json-glib
+    libglycin
 
     # recording
     pipewire
@@ -174,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
 
     # not declared at build time, but typelib is needed at runtime
+    libgudev
     libgweather
     libnma-gtk4
     webkitgtk_6_0 # for gnome-shell-portal-helper
@@ -181,7 +184,6 @@ stdenv.mkDerivation (finalAttrs: {
     # for gnome-extension tool
     bash-completion
     gnome-autoar
-    json-glib
 
     # for tools
     pythonEnv
@@ -201,7 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -f man/gnome-shell.1
     rm data/theme/gnome-shell-{light,dark}.css
 
-    substituteInPlace meson.build subprojects/extensions-app/meson.build \
+    substituteInPlace meson.build \
       --replace-fail "gjs = find_program('gjs')" "gjs = find_program('${lib.getExe gjs}')"
   '';
 
