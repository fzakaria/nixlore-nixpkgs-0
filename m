From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lomiri: register lomiri packages for dbus
Date: Mon, 09 Nov 2026 13:19:10 +0000
Message-ID: <585452.patch.e0e82b5d26c8@nixpkgs.nixlore.dev>
In-Reply-To: <585452@nixpkgs.nixlore.dev>
References: <585452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585452/commits/e0e82b5d26c8920edc38e680a57e6b1bff928bf9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/nixpkgs#573943 stops the dbus daemons from searching the system
profile, so dbus files only reach them through services.dbus.packages.

Share the package list between environment.systemPackages and
services.dbus.packages, so the two stay consistent.
Adding a package without dbus files is harmless.
---
 .../services/desktop-managers/lomiri.nix      | 86 +++++++++----------
 1 file changed, 42 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index a05923fd82b5..88b881f1e236 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -7,6 +7,46 @@
 
 let
   cfg = config.services.desktopManager.lomiri;
+
+  lomiriPackages =
+    (with pkgs; [
+      glib # XDG MIME-related tools identify it as GNOME, add gio for MIME identification to work
+      libayatana-common
+      ubports-click
+    ])
+    # Qt5 qtwebengine is not secure: https://github.com/NixOS/nixpkgs/pull/435067
+    ++ (with pkgs.lomiri-qt6; [
+      morph-browser
+    ])
+    ++ (with pkgs.lomiri; [
+      hfd-service
+      libusermetrics
+      lomiri
+      lomiri-calculator-app
+      lomiri-calendar-app
+      lomiri-camera-app
+      lomiri-clock-app
+      lomiri-content-hub
+      lomiri-docviewer-app
+      lomiri-download-manager
+      lomiri-filemanager-app
+      lomiri-gallery-app
+      lomiri-history-service
+      lomiri-mediaplayer-app
+      lomiri-music-app
+      lomiri-polkit-agent
+      lomiri-schemas # exposes some required dbus interfaces
+      lomiri-session # wrappers to properly launch the session
+      lomiri-sounds
+      lomiri-system-settings
+      lomiri-telephony-service
+      lomiri-terminal-app
+      lomiri-thumbnailer
+      lomiri-url-dispatcher
+      mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
+      qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
+      teleports
+    ]);
 in
 {
   options.services.desktopManager.lomiri = {
@@ -93,45 +133,7 @@ in
       services.desktopManager.lomiri.basics = true;
 
       environment = {
-        systemPackages =
-          (with pkgs; [
-            glib # XDG MIME-related tools identify it as GNOME, add gio for MIME identification to work
-            libayatana-common
-            ubports-click
-          ])
-          # Qt5 qtwebengine is not secure: https://github.com/NixOS/nixpkgs/pull/435067
-          ++ (with pkgs.lomiri-qt6; [
-            morph-browser
-          ])
-          ++ (with pkgs.lomiri; [
-            hfd-service
-            libusermetrics
-            lomiri
-            lomiri-calculator-app
-            lomiri-calendar-app
-            lomiri-camera-app
-            lomiri-clock-app
-            lomiri-content-hub
-            lomiri-docviewer-app
-            lomiri-download-manager
-            lomiri-filemanager-app
-            lomiri-gallery-app
-            lomiri-history-service
-            lomiri-mediaplayer-app
-            lomiri-music-app
-            lomiri-polkit-agent
-            lomiri-schemas # exposes some required dbus interfaces
-            lomiri-session # wrappers to properly launch the session
-            lomiri-sounds
-            lomiri-system-settings
-            lomiri-telephony-service
-            lomiri-terminal-app
-            lomiri-thumbnailer
-            lomiri-url-dispatcher
-            mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
-            qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
-            teleports
-          ]);
+        systemPackages = lomiriPackages;
       };
 
       hardware = {
@@ -145,11 +147,7 @@ in
         lomiri-download-manager
       ];
 
-      services.dbus.packages = with pkgs.lomiri; [
-        hfd-service
-        libusermetrics
-        lomiri-download-manager
-      ];
+      services.dbus.packages = lomiriPackages;
 
       services.accounts-daemon.enable = true;
       services.udisks2.enable = true;
