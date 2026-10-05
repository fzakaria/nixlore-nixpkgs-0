From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lomiri: Add printing app
Date: Mon, 05 Oct 2026 23:33:45 +0000
Message-ID: <570669.patch.2bb9eddca335@nixpkgs.nixlore.dev>
In-Reply-To: <570669@nixpkgs.nixlore.dev>
References: <570669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570669/commits/2bb9eddca335d87a63ca286153cbe163cbddb11c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only really makes sense with CUPS enabled, so

- default-enable CUPS when Lomiri DE is enabled, so things work OOTB
- add lomiri-printing-app when CUPS is enabled
---
 .../services/desktop-managers/lomiri.nix      | 66 +++++++++++--------
 1 file changed, 37 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index a05923fd82b5..d4e7fedbf99e 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -103,35 +103,41 @@ in
           ++ (with pkgs.lomiri-qt6; [
             morph-browser
           ])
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
+          ++ (
+            with pkgs.lomiri;
+            [
+              hfd-service
+              libusermetrics
+              lomiri
+              lomiri-calculator-app
+              lomiri-calendar-app
+              lomiri-camera-app
+              lomiri-clock-app
+              lomiri-content-hub
+              lomiri-docviewer-app
+              lomiri-download-manager
+              lomiri-filemanager-app
+              lomiri-gallery-app
+              lomiri-history-service
+              lomiri-mediaplayer-app
+              lomiri-music-app
+              lomiri-polkit-agent
+              lomiri-schemas # exposes some required dbus interfaces
+              lomiri-session # wrappers to properly launch the session
+              lomiri-sounds
+              lomiri-system-settings
+              lomiri-telephony-service
+              lomiri-terminal-app
+              lomiri-thumbnailer
+              lomiri-url-dispatcher
+              mediascanner2 # TODO possibly needs to be kicked off by graphical-session.target
+              qtmir # not having its desktop file for Xwayland available causes any X11 application to crash the session
+              teleports
+            ]
+            ++ lib.optionals config.services.printing.enable [
+              lomiri-printing-app
+            ]
+          );
       };
 
       hardware = {
@@ -140,6 +146,8 @@ in
 
       networking.networkmanager.enable = lib.mkDefault true;
 
+      services.printing.enable = lib.mkDefault true;
+
       systemd.packages = with pkgs.lomiri; [
         hfd-service
         lomiri-download-manager
