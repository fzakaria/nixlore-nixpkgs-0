From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Cinnamon, MATE and Xfce
Date: Sat, 03 Oct 2026 13:43:16 +0000
Message-ID: <569809.patch.812f005a9726@nixpkgs.nixlore.dev>
In-Reply-To: <569809@nixpkgs.nixlore.dev>
References: <569809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569809/commits/812f005a9726b0206bc7b34f21f2a8ac005741fe
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-desktop/package.nix         | 4 ++--
 pkgs/by-name/ci/cinnamon-session/package.nix         | 4 ++--
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix | 4 ++--
 pkgs/by-name/ma/mate-control-center/package.nix      | 4 ++--
 pkgs/by-name/ma/mate-screensaver/package.nix         | 4 ++--
 pkgs/by-name/ma/mate-session-manager/package.nix     | 4 ++--
 pkgs/by-name/ma/mate-system-monitor/package.nix      | 4 ++--
 pkgs/by-name/xf/xfce4-notifyd/package.nix            | 4 ++--
 pkgs/by-name/xf/xfce4-screensaver/package.nix        | 4 ++--
 9 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index 03394b5953ee..2408cdeb2b78 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -12,7 +12,7 @@
   python3,
   lib,
   stdenv,
-  systemd,
+  systemdLibs,
   xkeyboard_config,
   libxrandr,
   libxext,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gdk-pixbuf
     isocodes
-    systemd
+    systemdLibs
     xkeyboard_config
     libxkbfile
     libxext
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 1628fa160e20..dbdaddc1cfc7 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -14,7 +14,7 @@
   python3,
   lib,
   stdenv,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   xapp,
   libxtst,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxcomposite
 
-    systemd
+    systemdLibs
 
     libxtst
     libxrender
diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index 31ca356ee79d..5fa0c3a05adc 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -13,7 +13,7 @@
   pkg-config,
   lib,
   stdenv,
-  systemd,
+  systemdLibs,
   upower,
   cups,
   polkit,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2
     libcanberra-gtk3
     libnotify
-    systemd
+    systemdLibs
     upower
     cups
     polkit
diff --git a/pkgs/by-name/ma/mate-control-center/package.nix b/pkgs/by-name/ma/mate-control-center/package.nix
index f4f24171785b..642b05ba8bca 100644
--- a/pkgs/by-name/ma/mate-control-center/package.nix
+++ b/pkgs/by-name/ma/mate-control-center/package.nix
@@ -29,7 +29,7 @@
   mate-panel,
   mate-settings-daemon,
   udisks,
-  systemd,
+  systemdLibs,
   hicolor-icon-theme,
   wrapGAppsHook3,
   yelp-tools,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     mate-panel # for org.mate.panel schema, see m-c-c#678
     mate-settings-daemon
     udisks
-    systemd
+    systemdLibs
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ma/mate-screensaver/package.nix b/pkgs/by-name/ma/mate-screensaver/package.nix
index aa3ca2d74205..88b7c304ca3b 100644
--- a/pkgs/by-name/ma/mate-screensaver/package.nix
+++ b/pkgs/by-name/ma/mate-screensaver/package.nix
@@ -16,7 +16,7 @@
   mate-menus,
   mate-panel,
   pam,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   gitUpdater,
 }:
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     mate-menus
     mate-panel
     pam
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [ "--without-console-kit" ];
diff --git a/pkgs/by-name/ma/mate-session-manager/package.nix b/pkgs/by-name/ma/mate-session-manager/package.nix
index ce3705193afb..cd8bdd5f2eea 100644
--- a/pkgs/by-name/ma/mate-session-manager/package.nix
+++ b/pkgs/by-name/ma/mate-session-manager/package.nix
@@ -6,7 +6,7 @@
   gettext,
   xtrans,
   dbus-glib,
-  systemd,
+  systemdLibs,
   libsm,
   libxtst,
   glib,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus-glib
-    systemd
+    systemdLibs
     libsm
     libxtst
     gtk3
diff --git a/pkgs/by-name/ma/mate-system-monitor/package.nix b/pkgs/by-name/ma/mate-system-monitor/package.nix
index 06ece55fd14b..51c664fded17 100644
--- a/pkgs/by-name/ma/mate-system-monitor/package.nix
+++ b/pkgs/by-name/ma/mate-system-monitor/package.nix
@@ -10,7 +10,7 @@
   libgtop,
   librsvg,
   polkit,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   mate-desktop,
   gitUpdater,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgtop
     librsvg
     polkit
-    systemd
+    systemdLibs
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/xf/xfce4-notifyd/package.nix b/pkgs/by-name/xf/xfce4-notifyd/package.nix
index 8c06e8af00d3..fb68cdf83c72 100644
--- a/pkgs/by-name/xf/xfce4-notifyd/package.nix
+++ b/pkgs/by-name/xf/xfce4-notifyd/package.nix
@@ -17,7 +17,7 @@
   libxfce4ui,
   libxfce4util,
   sqlite,
-  systemd,
+  systemdLibs,
   xfce4-panel,
   xfconf,
   gitUpdater,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4ui
     libxfce4util
     sqlite
-    systemd
+    systemdLibs
     xfce4-panel
     xfconf
   ];
diff --git a/pkgs/by-name/xf/xfce4-screensaver/package.nix b/pkgs/by-name/xf/xfce4-screensaver/package.nix
index 74f19b53a0eb..fbf9e4485586 100644
--- a/pkgs/by-name/xf/xfce4-screensaver/package.nix
+++ b/pkgs/by-name/xf/xfce4-screensaver/package.nix
@@ -23,7 +23,7 @@
   libxklavier,
   pam,
   python3,
-  systemd,
+  systemdLibs,
   xfconf,
   xfdesktop,
   gitUpdater,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxklavier
     pam
     pythonEnv
-    systemd
+    systemdLibs
     xfconf
   ];
 
