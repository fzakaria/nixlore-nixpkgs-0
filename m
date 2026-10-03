From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for GNOME components
Date: Sat, 03 Oct 2026 13:43:11 +0000
Message-ID: <569808.patch.b3be5911c127@nixpkgs.nixlore.dev>
In-Reply-To: <569808@nixpkgs.nixlore.dev>
References: <569808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569808/commits/b3be5911c1275ad055a74ab708075c4c86b7b27d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcr_3/package.nix                   | 6 +++---
 pkgs/by-name/gd/gdm/package.nix                     | 4 ++--
 pkgs/by-name/gn/gnome-boxes/package.nix             | 4 ++--
 pkgs/by-name/gn/gnome-desktop-testing/package.nix   | 4 ++--
 pkgs/by-name/gn/gnome-disk-utility/package.nix      | 4 ++--
 pkgs/by-name/gn/gnome-firmware/package.nix          | 4 ++--
 pkgs/by-name/gn/gnome-flashback/package.nix         | 4 ++--
 pkgs/by-name/gn/gnome-initial-setup/package.nix     | 4 ++--
 pkgs/by-name/gn/gnome-logs/package.nix              | 4 ++--
 pkgs/by-name/gn/gnome-packagekit/package.nix        | 4 ++--
 pkgs/by-name/gn/gnome-panel/package.nix             | 4 ++--
 pkgs/by-name/gn/gnome-remote-desktop/package.nix    | 4 ++--
 pkgs/by-name/gn/gnome-session/ctl.nix               | 4 ++--
 pkgs/by-name/gn/gnome-session/package.nix           | 4 ++--
 pkgs/by-name/gn/gnome-settings-daemon/package.nix   | 6 +++---
 pkgs/by-name/gn/gnome-settings-daemon48/package.nix | 6 +++---
 pkgs/by-name/gn/gnome-shell/package.nix             | 4 ++--
 pkgs/by-name/gn/gnome-system-monitor/package.nix    | 4 ++--
 pkgs/by-name/hq/hqplayerd/rygel.nix                 | 4 ++--
 pkgs/by-name/lo/localsearch/package.nix             | 4 ++--
 pkgs/by-name/ry/rygel/package.nix                   | 4 ++--
 pkgs/by-name/sy/sysprof/package.nix                 | 4 ++--
 22 files changed, 47 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/gc/gcr_3/package.nix b/pkgs/by-name/gc/gcr_3/package.nix
index 73ac2531c2c9..724064dc8983 100644
--- a/pkgs/by-name/gc/gcr_3/package.nix
+++ b/pkgs/by-name/gc/gcr_3/package.nix
@@ -15,8 +15,8 @@
   pango,
   libsecret,
   openssh,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   gobject-introspection,
   wrapGAppsHook3,
   gi-docgen,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssh
   ]
   ++ lib.optionals systemdSupport [
-    systemd
+    systemdLibs
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index ca207b294483..7069547ee359 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -15,7 +15,7 @@
   libxdmcp,
   libxcb,
   gnome,
-  systemd,
+  systemdLibs,
   dconf,
   gtk3,
   pam,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     plymouth
     polkit
-    systemd
+    systemdLibs
   ];
 
   patches = [
diff --git a/pkgs/by-name/gn/gnome-boxes/package.nix b/pkgs/by-name/gn/gnome-boxes/package.nix
index 0cc0a8d4bf67..291511cfb19d 100644
--- a/pkgs/by-name/gn/gnome-boxes/package.nix
+++ b/pkgs/by-name/gn/gnome-boxes/package.nix
@@ -19,7 +19,7 @@
   libhandy,
   libsoup_3,
   libosinfo,
-  systemd,
+  systemdLibs,
   vala,
   libcap,
   yajl,
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     numactl
     spice-gtk
     spice-protocol
-    systemd
+    systemdLibs
     vte
     webkitgtk_4_1
     yajl
diff --git a/pkgs/by-name/gn/gnome-desktop-testing/package.nix b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
index 4e5af574cd7f..9204a3d4c5a5 100644
--- a/pkgs/by-name/gn/gnome-desktop-testing/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop-testing/package.nix
@@ -4,7 +4,7 @@
   glib,
   autoreconfHook,
   pkg-config,
-  systemd,
+  systemdLibs,
   fetchFromGitLab,
   nix-update-script,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemd
+    systemdLibs
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/gn/gnome-disk-utility/package.nix b/pkgs/by-name/gn/gnome-disk-utility/package.nix
index 6de8af9fa7b0..646b7a6b97d5 100644
--- a/pkgs/by-name/gn/gnome-disk-utility/package.nix
+++ b/pkgs/by-name/gn/gnome-disk-utility/package.nix
@@ -23,7 +23,7 @@
   meson,
   ninja,
   pkg-config,
-  systemd,
+  systemdLibs,
   udisks,
   wrapGAppsHook3,
   xz,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     libpwquality
     libsecret
-    systemd
+    systemdLibs
     udisks
     xz
   ];
diff --git a/pkgs/by-name/gn/gnome-firmware/package.nix b/pkgs/by-name/gn/gnome-firmware/package.nix
index 0f305e85e0b9..6a191aec7e7c 100644
--- a/pkgs/by-name/gn/gnome-firmware/package.nix
+++ b/pkgs/by-name/gn/gnome-firmware/package.nix
@@ -14,7 +14,7 @@
   meson,
   ninja,
   pkg-config,
-  systemd,
+  systemdLibs,
   help2man,
   wrapGAppsHook4,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     libxmlb
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/gn/gnome-flashback/package.nix b/pkgs/by-name/gn/gnome-flashback/package.nix
index 0e7d8bc5b4d1..166a99701080 100644
--- a/pkgs/by-name/gn/gnome-flashback/package.nix
+++ b/pkgs/by-name/gn/gnome-flashback/package.nix
@@ -22,7 +22,7 @@
   polkit,
   gdm,
   replaceVars,
-  systemd,
+  systemdLibs,
   tecla,
   upower,
   pam,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     polkit
     gdm
     gnome-panel
-    systemd
+    systemdLibs
     upower
     pam
     xkeyboard_config
diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
index 734644ba3fd6..6789de3656ff 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/package.nix
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -27,7 +27,7 @@
   pango,
   polkit,
   webkitgtk_6_0,
-  systemd,
+  systemdLibs,
   libadwaita,
   libnma-gtk4,
   tzdata,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    systemd
+    systemdLibs
     wrapGAppsHook4
   ];
 
diff --git a/pkgs/by-name/gn/gnome-logs/package.nix b/pkgs/by-name/gn/gnome-logs/package.nix
index a98e96fc6e92..3b3db855e5f5 100644
--- a/pkgs/by-name/gn/gnome-logs/package.nix
+++ b/pkgs/by-name/gn/gnome-logs/package.nix
@@ -18,7 +18,7 @@
   libxslt,
   docbook-xsl-nons,
   docbook_xml_dtd_43,
-  systemd,
+  systemdLibs,
   gsettings-desktop-schemas,
 }:
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk4
     libadwaita
-    systemd
+    systemdLibs
     gsettings-desktop-schemas
   ];
 
diff --git a/pkgs/by-name/gn/gnome-packagekit/package.nix b/pkgs/by-name/gn/gnome-packagekit/package.nix
index 4712d5292ad9..45aee61523c3 100644
--- a/pkgs/by-name/gn/gnome-packagekit/package.nix
+++ b/pkgs/by-name/gn/gnome-packagekit/package.nix
@@ -10,7 +10,7 @@
   packagekit,
   polkit,
   gtk3,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   desktop-file-utils,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk3
     packagekit
-    systemd
+    systemdLibs
     polkit
   ];
 
diff --git a/pkgs/by-name/gn/gnome-panel/package.nix b/pkgs/by-name/gn/gnome-panel/package.nix
index ccc37319eee2..46e2e9699863 100644
--- a/pkgs/by-name/gn/gnome-panel/package.nix
+++ b/pkgs/by-name/gn/gnome-panel/package.nix
@@ -19,7 +19,7 @@
   libxml2,
   pkg-config,
   polkit,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
 }:
 
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgweather
     libwnck
     polkit
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
index 15d17bd37689..c06ce4f8bf58 100644
--- a/pkgs/by-name/gn/gnome-remote-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -19,7 +19,7 @@
   shaderc,
   nv-codec-headers-11,
   pipewire,
-  systemd,
+  systemdLibs,
   libsecret,
   libnotify,
   libopus,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     libxkbcommon
     pipewire
-    systemd
+    systemdLibs
     polkit # For polkit-gobject
   ];
 
diff --git a/pkgs/by-name/gn/gnome-session/ctl.nix b/pkgs/by-name/gn/gnome-session/ctl.nix
index 35f35b3e72d3..7edb67c1a8e1 100644
--- a/pkgs/by-name/gn/gnome-session/ctl.nix
+++ b/pkgs/by-name/gn/gnome-session/ctl.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   glib,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
 }:
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemd
+    systemdLibs
   ];
 
   meta = {
diff --git a/pkgs/by-name/gn/gnome-session/package.nix b/pkgs/by-name/gn/gnome-session/package.nix
index 2ae9f47e8790..862c7025fec4 100644
--- a/pkgs/by-name/gn/gnome-session/package.nix
+++ b/pkgs/by-name/gn/gnome-session/package.nix
@@ -19,7 +19,7 @@
   docbook_xml_dtd_45,
   libxslt,
   gettext,
-  systemd,
+  systemdLibs,
   gnome-session-ctl,
   wrapGAppsNoGuiHook,
 }:
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-desktop
     gnome-settings-daemon
     gsettings-desktop-schemas
-    systemd
+    systemdLibs
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/gn/gnome-settings-daemon/package.nix b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
index c340ef7f278a..51e304dca688 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon/package.nix
@@ -32,12 +32,12 @@
   polkit,
   replaceVars,
   stdenv,
-  systemd,
+  systemdLibs,
   tzdata,
   udevCheckHook,
   upower,
   wrapGAppsNoGuiHook,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     upower
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
index 02c1d8ee6940..6ab46d33b8bd 100644
--- a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
@@ -22,7 +22,7 @@
   polkit,
   gsettings-desktop-schemas,
   geoclue2,
-  systemd,
+  systemdLibs,
   libgudev,
   libwacom,
   libxslt,
@@ -38,7 +38,7 @@
   gcr_4,
   gnome-session-ctl,
   udevCheckHook,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     gcr_4
   ]
   ++ lib.optionals withSystemd [
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 5e43836fbfa1..3c6c98093f4e 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -47,7 +47,7 @@
   gtk4,
   libadwaita,
   sassc,
-  systemd,
+  systemdLibs,
   pipewire,
   gst_all_1,
   adwaita-icon-theme,
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     gsettings-desktop-schemas
     gnome-keyring
     glib
diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
index ee47dd258239..7d2fea2a0c51 100644
--- a/pkgs/by-name/gn/gnome-system-monitor/package.nix
+++ b/pkgs/by-name/gn/gnome-system-monitor/package.nix
@@ -20,7 +20,7 @@
   librsvg,
   gdk-pixbuf,
   libgtop,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     librsvg
     gsettings-desktop-schemas
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/hq/hqplayerd/rygel.nix b/pkgs/by-name/hq/hqplayerd/rygel.nix
index b8fb0c496e6e..d17cd9ad9cd5 100644
--- a/pkgs/by-name/hq/hqplayerd/rygel.nix
+++ b/pkgs/by-name/hq/hqplayerd/rygel.nix
@@ -22,7 +22,7 @@
   gtk3,
   libmediaart,
   sqlite,
-  systemd,
+  systemdLibs,
   tinysparql,
   shared-mime-info,
   gnome,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     gtk3
     libmediaart
     sqlite
-    systemd
+    systemdLibs
     tinysparql
     shared-mime-info
   ]
diff --git a/pkgs/by-name/lo/localsearch/package.nix b/pkgs/by-name/lo/localsearch/package.nix
index 51702625ae46..6a67db7643aa 100644
--- a/pkgs/by-name/lo/localsearch/package.nix
+++ b/pkgs/by-name/lo/localsearch/package.nix
@@ -39,7 +39,7 @@
   libxml2,
   libzip,
   poppler,
-  systemd,
+  systemdLibs,
   taglib,
   upower,
   totem-pl-parser,
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libseccomp
-    systemd
+    systemdLibs
     upower
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index a22928d51c55..a3e4eeab9f6d 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -29,7 +29,7 @@
   libmediaart,
   pipewire,
   sqlite,
-  systemd,
+  systemdLibs,
   tinysparql,
   shared-mime-info,
   gnome,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitlab.gnome.org/GNOME/rygel/-/merge_requests/27
     libx11
     sqlite
-    systemd
+    systemdLibs
     tinysparql
     shared-mime-info
   ]
diff --git a/pkgs/by-name/sy/sysprof/package.nix b/pkgs/by-name/sy/sysprof/package.nix
index 113fe13becdf..fa03062d1273 100644
--- a/pkgs/by-name/sy/sysprof/package.nix
+++ b/pkgs/by-name/sy/sysprof/package.nix
@@ -19,7 +19,7 @@
   pkg-config,
   polkit,
   shared-mime-info,
-  systemd,
+  systemdLibs,
   wrapGAppsHook4,
   gnome,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     json-glib
     polkit
-    systemd
+    systemdLibs
     libadwaita
     libdex
     libpanel
