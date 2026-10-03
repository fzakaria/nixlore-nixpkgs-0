From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Pantheon
Date: Sat, 03 Oct 2026 13:43:05 +0000
Message-ID: <569807.patch.a009a6f48e62@nixpkgs.nixlore.dev>
In-Reply-To: <569807@nixpkgs.nixlore.dev>
References: <569807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569807/commits/a009a6f48e6222eca0171b7328cdc166f5413719
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/apps/elementary-files/default.nix      | 4 ++--
 .../apps/switchboard-plugs/parental-controls/default.nix      | 4 ++--
 .../pantheon/desktop/elementary-session-settings/default.nix  | 4 ++--
 pkgs/desktops/pantheon/desktop/gala/default.nix               | 4 ++--
 .../pantheon/services/elementary-settings-daemon/default.nix  | 4 ++--
 .../pantheon/services/pantheon-agent-polkit/default.nix       | 4 ++--
 .../pantheon/services/xdg-desktop-portal-pantheon/default.nix | 4 ++--
 7 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-files/default.nix b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
index 4371f554ee14..57a7c71d414d 100644
--- a/pkgs/desktops/pantheon/apps/elementary-files/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
@@ -22,7 +22,7 @@
   libcloudproviders,
   libgit2-glib,
   wrapGAppsHook3,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation rec {
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     pango
     poppler_gi
     sqlite
-    systemd
+    systemdLibs
     zeitgeist
   ];
 
diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
index 88750cafc278..273b45ab2d1c 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
@@ -20,7 +20,7 @@
   malcontent,
   polkit,
   switchboard,
-  systemd,
+  systemdLibs,
   iptables,
   nix-update-script,
 }:
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     malcontent
     polkit
     switchboard
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
index 837a868c8fc3..72817df7eb50 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
@@ -14,7 +14,7 @@
   elementary-default-settings,
   gnome-settings-daemon,
   runtimeShell,
-  systemd,
+  systemdLibs,
   writeText,
   meson,
   ninja,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnome-settings-daemon
     onboard
     orca
-    systemd
+    systemdLibs
   ];
 
   mesonFlags = [
diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
index e66e6a4a70a9..c63880cf5d01 100644
--- a/pkgs/desktops/pantheon/desktop/gala/default.nix
+++ b/pkgs/desktops/pantheon/desktop/gala/default.nix
@@ -24,7 +24,7 @@
   libhandy,
   mutter,
   sqlite,
-  systemd,
+  systemdLibs,
   nix-update-script,
 }:
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libhandy
     mutter
     sqlite
-    systemd
+    systemdLibs
   ];
 
   postPatch = ''
diff --git a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
index 493a1af30111..c94fd0ef3345 100644
--- a/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
+++ b/pkgs/desktops/pantheon/services/elementary-settings-daemon/default.nix
@@ -21,7 +21,7 @@
   granite,
   libgee,
   packagekit,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
 }:
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     granite
     libgee
     packagekit
-    systemd
+    systemdLibs
   ];
 
   passthru = {
diff --git a/pkgs/desktops/pantheon/services/pantheon-agent-polkit/default.nix b/pkgs/desktops/pantheon/services/pantheon-agent-polkit/default.nix
index 51e61bb1d429..4b4994b1e9e8 100644
--- a/pkgs/desktops/pantheon/services/pantheon-agent-polkit/default.nix
+++ b/pkgs/desktops/pantheon/services/pantheon-agent-polkit/default.nix
@@ -14,7 +14,7 @@
   granite7,
   pantheon-wayland,
   polkit,
-  systemd,
+  systemdLibs,
   wrapGAppsHook4,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libgee
     pantheon-wayland
     polkit
-    systemd
+    systemdLibs
   ];
 
   passthru = {
diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
index 46f3f614fabc..ef503785e49b 100644
--- a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
+++ b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
@@ -14,7 +14,7 @@
   gsettings-desktop-schemas,
   gtk4,
   pantheon-wayland,
-  systemd,
+  systemdLibs,
   libadwaita,
   libx11,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     gsettings-desktop-schemas
     gtk4
     pantheon-wayland
-    systemd
+    systemdLibs
     libadwaita
     libx11
   ];
