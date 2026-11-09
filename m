From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pantheon: register pantheon packages for dbus
Date: Mon, 09 Nov 2026 11:31:30 +0000
Message-ID: <585398.patch.411136a1b6ec@nixpkgs.nixlore.dev>
In-Reply-To: <585398@nixpkgs.nixlore.dev>
References: <585398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585398/commits/411136a1b6ec27fa8390695ead63857f573ee51b
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/nixpkgs#573943 stops the dbus daemons from searching the system
profile, so dbus files only reach them through services.dbus.packages.

Share the package lists between environment.systemPackages and
services.dbus.packages, so the two stay consistent.
Adding a package without dbus files is harmless.
---
 .../services/desktop-managers/pantheon.nix    | 169 +++++++++---------
 1 file changed, 89 insertions(+), 80 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 7cfcb21454e0..32e88104ce44 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -19,6 +19,84 @@ let
   };
 
   notExcluded = pkg: utils.disablePackageByName pkg config.environment.pantheon.excludePackages;
+
+  pantheonPackages =
+    (with pkgs.pantheon; [
+      elementary-session-settings
+      gala
+      gnome-settings-daemon
+      (switchboard-with-plugs.override {
+        plugs = cfg.extraSwitchboardPlugs;
+      })
+      (wingpanel-with-indicators.override {
+        indicators = cfg.extraWingpanelIndicators;
+      })
+    ])
+    ++ utils.removePackagesByName (
+      (with pkgs; [
+        desktop-file-utils
+        glib # for gsettings program
+        gnome-menus
+        adwaita-icon-theme
+        gtk3.out # for gtk-launch program
+        sound-theme-freedesktop
+        xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+      ])
+      ++ (with pkgs.pantheon; [
+        # Artwork
+        elementary-gtk-theme
+        elementary-icon-theme
+        elementary-sound-theme
+        elementary-wallpapers
+
+        # Desktop
+        elementary-default-settings
+        elementary-dock
+        elementary-shortcut-overlay
+
+        # Services
+        elementary-bluetooth-daemon
+        elementary-capnet-assist
+        elementary-notifications
+        elementary-settings-daemon
+        pantheon-agent-geoclue2
+        pantheon-agent-polkit
+      ])
+    ) config.environment.pantheon.excludePackages;
+
+  pantheonAppsPackages = utils.removePackagesByName (
+    [
+      pkgs.epiphany
+      pkgs.gnome-font-viewer
+      pkgs.file-roller
+      pkgs.papers
+    ]
+    ++ (
+      with pkgs.pantheon;
+      [
+        elementary-calculator
+        elementary-calendar
+        elementary-camera
+        elementary-code
+        elementary-files
+        elementary-mail
+        elementary-maps
+        elementary-monitor
+        elementary-music
+        elementary-photos
+        elementary-screenshot
+        elementary-tasks
+        elementary-terminal
+        elementary-videos
+      ]
+      ++ lib.optionals config.services.flatpak.enable [
+        # Only install appcenter if flatpak is enabled before
+        # https://github.com/NixOS/nixpkgs/issues/15932 is resolved.
+        appcenter
+        sideload
+      ]
+    )
+  ) config.environment.pantheon.excludePackages;
 in
 
 {
@@ -158,10 +236,11 @@ in
       services.touchegg.package = pkgs.pantheon.touchegg;
       services.tumbler.enable = mkDefault true;
       services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
-      services.dbus.packages = with pkgs.pantheon; [
-        switchboard-plug-power
-        elementary-default-settings # accountsservice extensions
-      ];
+      services.dbus.packages = [
+        pkgs.pantheon.switchboard-plug-power
+        pkgs.pantheon.elementary-default-settings # accountsservice extensions
+      ]
+      ++ pantheonPackages;
       services.pantheon.apps.enable = mkDefault true;
       services.pantheon.contractor.enable = mkDefault true;
       services.pantheon.parental-controls.enable = mkDefault true;
@@ -223,49 +302,7 @@ in
       };
 
       # Global environment
-      environment.systemPackages =
-        (with pkgs.pantheon; [
-          elementary-session-settings
-          gala
-          gnome-settings-daemon
-          (switchboard-with-plugs.override {
-            plugs = cfg.extraSwitchboardPlugs;
-          })
-          (wingpanel-with-indicators.override {
-            indicators = cfg.extraWingpanelIndicators;
-          })
-        ])
-        ++ utils.removePackagesByName (
-          (with pkgs; [
-            desktop-file-utils
-            glib # for gsettings program
-            gnome-menus
-            adwaita-icon-theme
-            gtk3.out # for gtk-launch program
-            sound-theme-freedesktop
-            xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-          ])
-          ++ (with pkgs.pantheon; [
-            # Artwork
-            elementary-gtk-theme
-            elementary-icon-theme
-            elementary-sound-theme
-            elementary-wallpapers
-
-            # Desktop
-            elementary-default-settings
-            elementary-dock
-            elementary-shortcut-overlay
-
-            # Services
-            elementary-bluetooth-daemon
-            elementary-capnet-assist
-            elementary-notifications
-            elementary-settings-daemon
-            pantheon-agent-geoclue2
-            pantheon-agent-polkit
-          ])
-        ) config.environment.pantheon.excludePackages;
+      environment.systemPackages = pantheonPackages;
 
       # Settings from elementary-default-settings
       # GTK4 will try both $XDG_CONFIG_DIRS/gtk-4.0 and ${gtk4}/etc/gtk-4.0, but not /etc/gtk-4.0.
@@ -324,39 +361,9 @@ in
     })
 
     (mkIf serviceCfg.apps.enable {
-      environment.systemPackages = utils.removePackagesByName (
-        [
-          pkgs.epiphany
-          pkgs.gnome-font-viewer
-          pkgs.file-roller
-          pkgs.papers
-        ]
-        ++ (
-          with pkgs.pantheon;
-          [
-            elementary-calculator
-            elementary-calendar
-            elementary-camera
-            elementary-code
-            elementary-files
-            elementary-mail
-            elementary-maps
-            elementary-monitor
-            elementary-music
-            elementary-photos
-            elementary-screenshot
-            elementary-tasks
-            elementary-terminal
-            elementary-videos
-          ]
-          ++ lib.optionals config.services.flatpak.enable [
-            # Only install appcenter if flatpak is enabled before
-            # https://github.com/NixOS/nixpkgs/issues/15932 is resolved.
-            appcenter
-            sideload
-          ]
-        )
-      ) config.environment.pantheon.excludePackages;
+      environment.systemPackages = pantheonAppsPackages;
+
+      services.dbus.packages = pantheonAppsPackages;
 
       # needed by screenshot
       fonts.packages = [
@@ -370,6 +377,8 @@ in
         file-roller-contract
       ];
 
+      services.dbus.packages = [ pkgs.pantheon.contractor ];
+
       environment.pathsToLink = [
         "/share/contractor"
       ];
