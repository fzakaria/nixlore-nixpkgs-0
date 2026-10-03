From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Ayatana indicators
Date: Sat, 03 Oct 2026 13:42:55 +0000
Message-ID: <569805.patch.8797efa312f5@nixpkgs.nixlore.dev>
In-Reply-To: <569805@nixpkgs.nixlore.dev>
References: <569805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569805/commits/8797efa312f57a4ef6b9cde9579b0b907e13fcf0
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-datetime/package.nix  | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-display/package.nix   | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-messages/package.nix  | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-power/package.nix     | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-session/package.nix   | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-sound/package.nix     | 4 ++--
 pkgs/by-name/in/indicator-application-gtk3/package.nix  | 4 ++--
 pkgs/by-name/li/libayatana-common/package.nix           | 4 ++--
 9 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
index cca64e866ca5..ad783eb6deb3 100644
--- a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
@@ -12,7 +12,7 @@
   libayatana-common,
   lomiri,
   pkg-config,
-  systemd,
+  systemdLibs,
   vala,
   wrapGAppsHook3,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri.cmake-extras
     glib
     libayatana-common
-    systemd
+    systemdLibs
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 94d6b865126e..5837d6c2e669 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -25,7 +25,7 @@
   pkg-config,
   properties-cpp,
   python3,
-  systemd,
+  systemdLibs,
   tzdata,
   wrapGAppsHook3,
   # Generates a different indicator
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     libuuid
     properties-cpp
-    systemd
+    systemdLibs
   ]
   ++ (with gst_all_1; [
     gstreamer
diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
index 5887c3ce1aa8..cf67bc9e02d7 100644
--- a/pkgs/by-name/ay/ayatana-indicator-display/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
@@ -23,7 +23,7 @@
   pkg-config,
   properties-cpp,
   python3,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   xsct,
 }:
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgudev
     librda
     libsForQt5.qtbase
-    systemd
+    systemdLibs
   ]
   ++ (with lomiri; [
     cmake-extras
diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
index 51bd2f68da83..4024cdc12f6f 100644
--- a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
@@ -19,7 +19,7 @@
   lomiri,
   pkg-config,
   python3,
-  systemd,
+  systemdLibs,
   vala,
   wrapGAppsHook3,
 }:
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri.cmake-extras
     glib
     gobject-introspection
-    systemd
+    systemdLibs
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/ay/ayatana-indicator-power/package.nix b/pkgs/by-name/ay/ayatana-indicator-power/package.nix
index b1aa6fed05fa..b357684011c4 100644
--- a/pkgs/by-name/ay/ayatana-indicator-power/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-power/package.nix
@@ -16,7 +16,7 @@
   lomiri-qt6,
   pkg-config,
   python3,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
 }:
 
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libayatana-common
     libnotify
     librda
-    systemd
+    systemdLibs
   ]
   ++ (with lomiri-qt6; [
     cmake-extras
diff --git a/pkgs/by-name/ay/ayatana-indicator-session/package.nix b/pkgs/by-name/ay/ayatana-indicator-session/package.nix
index 9b48ca33f5a9..bcf5967ff9f2 100644
--- a/pkgs/by-name/ay/ayatana-indicator-session/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-session/package.nix
@@ -16,7 +16,7 @@
   lomiri-qt6,
   mate-settings-daemon,
   pkg-config,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
 }:
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     libayatana-common
     librda
-    systemd
+    systemdLibs
 
     # TODO these bloat the closure size alot, just so the indicator doesn't have the potential to crash.
     # is there a better way to give it access to DE-specific schemas as needed?
diff --git a/pkgs/by-name/ay/ayatana-indicator-sound/package.nix b/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
index f73be0485ca3..9775f2238cb1 100644
--- a/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
@@ -21,7 +21,7 @@
   lomiri,
   pkg-config,
   python3,
-  systemd,
+  systemdLibs,
   vala,
   wrapGAppsHook3,
 }:
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     libpulseaudio
     libxml2
-    systemd
+    systemdLibs
   ]
   ++ (with lomiri; [
     cmake-extras
diff --git a/pkgs/by-name/in/indicator-application-gtk3/package.nix b/pkgs/by-name/in/indicator-application-gtk3/package.nix
index c4ef783c7cc6..19cc2cf49de0 100644
--- a/pkgs/by-name/in/indicator-application-gtk3/package.nix
+++ b/pkgs/by-name/in/indicator-application-gtk3/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchbzr,
   pkg-config,
-  systemd,
+  systemdLibs,
   autoreconfHook,
   glib,
   dbus-glib,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     glib
     dbus-glib
     json-glib
-    systemd
+    systemdLibs
     gtk3
     libindicator
     libdbusmenu-gtk3
diff --git a/pkgs/by-name/li/libayatana-common/package.nix b/pkgs/by-name/li/libayatana-common/package.nix
index a5ba8dfa2ab2..5584ae3cabfb 100644
--- a/pkgs/by-name/li/libayatana-common/package.nix
+++ b/pkgs/by-name/li/libayatana-common/package.nix
@@ -11,7 +11,7 @@
   intltool,
   lomiri,
   pkg-config,
-  systemd,
+  systemdLibs,
   vala,
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     lomiri.cmake-extras
     glib
     lomiri.lomiri-url-dispatcher
-    systemd
+    systemdLibs
   ];
 
   checkInputs = [
