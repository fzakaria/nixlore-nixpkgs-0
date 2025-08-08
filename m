From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geary: 46.0 -> 46.0-unstable-2026-05-30
Date: Fri, 08 Aug 2025 11:00:54 +0000
Message-ID: <431981.patch.6a3ef694b94c@nixpkgs.nixlore.dev>
In-Reply-To: <431981@nixpkgs.nixlore.dev>
References: <431981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431981/commits/6a3ef694b94cfc286e3391e1064429500cee9d5c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geary/gtk4-fix.patch | 15 ++++++++++
 pkgs/by-name/ge/geary/package.nix    | 43 +++++++++++++++++-----------
 2 files changed, 42 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ge/geary/gtk4-fix.patch

diff --git a/pkgs/by-name/ge/geary/gtk4-fix.patch b/pkgs/by-name/ge/geary/gtk4-fix.patch
new file mode 100644
index 000000000000..e2ceed82cfb0
--- /dev/null
+++ b/pkgs/by-name/ge/geary/gtk4-fix.patch
@@ -0,0 +1,15 @@
+diff --git a/src/client/accounts/accounts-editor-list-pane.vala b/src/client/accounts/accounts-editor-list-pane.vala
+index 945a09715..ac38e7c27 100644
+--- a/src/client/accounts/accounts-editor-list-pane.vala
++++ b/src/client/accounts/accounts-editor-list-pane.vala
+@@ -393,8 +393,8 @@ private class Accounts.AccountListRow : Adw.ActionRow {
+         drag_widget.append(drag_row);
+         drag_widget.drag_highlight_row(drag_row);
+ 
+-        var drag_icon = new Gtk.DragIcon.get_for_drag(drag);
+-        drag_icon.child = drag_widget;
++        var drag_icon = (Gtk.DragIcon) Gtk.DragIcon.get_for_drag(drag);
++        drag_icon.set_child(drag_widget);
+         drag.set_hotspot((int) this.drag_x, (int) this.drag_y);
+ 
+         // Set a visual hint that the row is being dragged
diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index ea99c747f6e1..a160d3b038ed 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   pkg-config,
-  gtk3,
+  gtk4,
   vala,
   enchant,
   wrapGAppsHook3,
@@ -13,7 +13,7 @@
   gnome-online-accounts,
   gsettings-desktop-schemas,
   adwaita-icon-theme,
-  libpeas,
+  libpeas2,
   libsecret,
   gmime3,
   isocodes,
@@ -21,12 +21,11 @@
   libxml2,
   gettext,
   sqlite,
-  gcr,
   json-glib,
   itstool,
   libgee,
   gnome,
-  webkitgtk_4_1,
+  webkitgtk_6_0,
   python3,
   gnutls,
   cacert,
@@ -43,15 +42,22 @@
   libytnef,
   libhandy,
   gsound,
+  cmake,
+  gcr_4,
+  libspelling,
+  libadwaita,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "geary";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/geary/${lib.versions.major finalAttrs.version}/geary-${finalAttrs.version}.tar.xz";
-    hash = "sha256-r60VEwKBfd8Ji15BbnrH8tXupWejuAu5C9PGKv0TuaE=";
+  version = "46.0-unstable-2026-05-30";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "geary";
+    rev = "9f81374a146cc17c6356b080e1c61b34d3e853ac";
+    hash = "sha256-xOqoWzIDdsScEeayqmSoW/Mv4iaFWYB0GYUnTw4c2gI=";
   };
 
   nativeBuildInputs = [
@@ -66,33 +72,36 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     vala
     wrapGAppsHook3
+    cmake
   ];
 
   buildInputs = [
     adwaita-icon-theme
     enchant
     folks
-    gcr
     glib-networking
     gmime3
     gnome-online-accounts
     gsettings-desktop-schemas
     gsound
     gspell
-    gtk3
+    gtk4
     isocodes
     icu
     json-glib
     libgee
     libhandy
-    libpeas
+    libpeas2
     libsecret
     libunwind
     libstemmer
     libxml2
     libytnef
     sqlite
-    webkitgtk_4_1
+    webkitgtk_6_0
+    gcr_4
+    libspelling
+    libadwaita
   ];
 
   nativeCheckInputs = [
@@ -110,6 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  patches = [ ./gtk4-fix.patch ];
+
   postPatch = ''
     chmod +x build-aux/git_version.py
 
@@ -117,8 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Only used for generating .pot file
     # https://gitlab.gnome.org/GNOME/geary/-/merge_requests/856
-    substituteInPlace meson.build \
-      --replace-fail "appstream_glib = dependency('appstream-glib', version: '>=0.7.10')" ""
+    #substituteInPlace meson.build \
+    #  --replace-fail "appstream_glib = dependency('appstream-glib', version: '>=0.7.10')" ""
 
     chmod +x desktop/geary-attach
   '';
