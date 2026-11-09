From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: register gnome packages for dbus
Date: Mon, 09 Nov 2026 11:09:28 +0000
Message-ID: <585391.patch.55a80ecc0f42@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391/commits/55a80ecc0f4271904a7c071009d7648b8291e810
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/nixpkgs#573943 stops the dbus daemons from searching the system
profile, so dbus files only reach them through services.dbus.packages.

Share each package list between environment.systemPackages and
services.dbus.packages, so the two stay consistent.
Adding a package without dbus files is harmless.
---
 .../services/desktop-managers/gnome.nix       | 180 ++++++++++--------
 1 file changed, 96 insertions(+), 84 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 15e95b8346ef..0dd5654fc19b 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -77,6 +77,94 @@ let
 
   removeExcluded =
     pkgList: utils.removePackagesByName pkgList config.environment.gnome.excludePackages;
+
+  # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
+  coreShellPackages =
+    let
+      mandatoryPackages = [
+        pkgs.gnome-shell
+      ];
+      optionalPackages = [
+        pkgs.adwaita-icon-theme
+        nixos-background-info
+        pkgs.glycin-thumbnailer # Image thumbnailers
+        pkgs.gnome-backgrounds
+        pkgs.gnome-bluetooth
+        pkgs.gnome-color-manager
+        pkgs.gnome-control-center
+        pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
+        pkgs.gnome-user-docs
+        pkgs.glib # for gsettings program
+        pkgs.gnome-menus
+        pkgs.gst-thumbnailers # Audio and video thumbnailers
+        pkgs.gtk3.out # for gtk-launch program
+        pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+        pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
+        pkgs.gnome-extensions-app
+        pkgs.gnome-tecla
+      ];
+    in
+    mandatoryPackages ++ removeExcluded optionalPackages;
+
+  coreAppsPackages = removeExcluded [
+    pkgs.baobab
+    pkgs.decibels
+    pkgs.epiphany
+    pkgs.gnome-calculator
+    pkgs.gnome-calendar
+    pkgs.gnome-characters
+    pkgs.gnome-clocks
+    pkgs.gnome-connections
+    pkgs.gnome-console
+    pkgs.gnome-contacts
+    # gnome-disk-utility is controlled below via `programs.gnome-disks`
+    pkgs.gnome-font-viewer
+    pkgs.gnome-logs
+    pkgs.gnome-maps
+    pkgs.gnome-music
+    # gnome-software is controlled below via `services.gnome.gnome-software`
+    pkgs.gnome-system-monitor
+    pkgs.gnome-text-editor
+    pkgs.gnome-weather
+    pkgs.loupe
+    pkgs.nautilus
+    pkgs.papers
+    pkgs.showtime
+    pkgs.simple-scan
+    pkgs.snapshot
+    pkgs.yelp
+  ];
+
+  gamesPackages = removeExcluded [
+    pkgs.aisleriot
+    pkgs.atomix
+    pkgs.five-or-more
+    pkgs.four-in-a-row
+    pkgs.gnome-2048
+    pkgs.gnome-chess
+    pkgs.gnome-klotski
+    pkgs.gnome-mahjongg
+    pkgs.gnome-mines
+    pkgs.gnome-nibbles
+    pkgs.gnome-robots
+    pkgs.gnome-sudoku
+    pkgs.gnome-taquin
+    pkgs.gnome-tetravex
+    pkgs.hitori
+    pkgs.iagno
+    pkgs.lightsoff
+    pkgs.quadrapassel
+    pkgs.swell-foop
+    pkgs.tali
+  ];
+
+  developerToolsPackages = removeExcluded [
+    pkgs.dconf-editor
+    pkgs.devhelp
+    pkgs.d-spy
+    pkgs.gnome-builder
+    pkgs.sysprof
+  ];
 in
 
 {
@@ -439,65 +527,14 @@ in
         pkgs.adwaita-fonts
       ];
 
-      # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/gnome-48/elements/core/meta-gnome-core-shell.bst
-      environment.systemPackages =
-        let
-          mandatoryPackages = [
-            pkgs.gnome-shell
-          ];
-          optionalPackages = [
-            pkgs.adwaita-icon-theme
-            nixos-background-info
-            pkgs.glycin-thumbnailer # Image thumbnailers
-            pkgs.gnome-backgrounds
-            pkgs.gnome-bluetooth
-            pkgs.gnome-color-manager
-            pkgs.gnome-control-center
-            pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
-            pkgs.gnome-user-docs
-            pkgs.glib # for gsettings program
-            pkgs.gnome-menus
-            pkgs.gst-thumbnailers # Audio and video thumbnailers
-            pkgs.gtk3.out # for gtk-launch program
-            pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-            pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
-            pkgs.gnome-extensions-app
-            pkgs.gnome-tecla
-          ];
-        in
-        mandatoryPackages ++ removeExcluded optionalPackages;
+      environment.systemPackages = coreShellPackages;
+      services.dbus.packages = coreShellPackages;
     })
 
     # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-51/elements/core/meta-gnome-core-apps.bst
     (lib.mkIf serviceCfg.core-apps.enable {
-      environment.systemPackages = removeExcluded [
-        pkgs.baobab
-        pkgs.decibels
-        pkgs.epiphany
-        pkgs.gnome-calculator
-        pkgs.gnome-calendar
-        pkgs.gnome-characters
-        pkgs.gnome-clocks
-        pkgs.gnome-connections
-        pkgs.gnome-console
-        pkgs.gnome-contacts
-        # gnome-disk-utility is controlled below via `programs.gnome-disks`
-        pkgs.gnome-font-viewer
-        pkgs.gnome-logs
-        pkgs.gnome-maps
-        pkgs.gnome-music
-        # gnome-software is controlled below via `services.gnome.gnome-software`
-        pkgs.gnome-system-monitor
-        pkgs.gnome-text-editor
-        pkgs.gnome-weather
-        pkgs.loupe
-        pkgs.nautilus
-        pkgs.papers
-        pkgs.showtime
-        pkgs.simple-scan
-        pkgs.snapshot
-        pkgs.yelp
-      ];
+      environment.systemPackages = coreAppsPackages;
+      services.dbus.packages = coreAppsPackages;
 
       # Enable default program modules
       # Since some of these have a corresponding package, we only
@@ -531,39 +568,14 @@ in
 
     # Note: This is an arbitrary list of packages, there is no "official" list of GNOME games.
     (lib.mkIf serviceCfg.games.enable {
-      environment.systemPackages = removeExcluded [
-        pkgs.aisleriot
-        pkgs.atomix
-        pkgs.five-or-more
-        pkgs.four-in-a-row
-        pkgs.gnome-2048
-        pkgs.gnome-chess
-        pkgs.gnome-klotski
-        pkgs.gnome-mahjongg
-        pkgs.gnome-mines
-        pkgs.gnome-nibbles
-        pkgs.gnome-robots
-        pkgs.gnome-sudoku
-        pkgs.gnome-taquin
-        pkgs.gnome-tetravex
-        pkgs.hitori
-        pkgs.iagno
-        pkgs.lightsoff
-        pkgs.quadrapassel
-        pkgs.swell-foop
-        pkgs.tali
-      ];
+      environment.systemPackages = gamesPackages;
+      services.dbus.packages = gamesPackages;
     })
 
     # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-51/elements/core/meta-gnome-core-developer-tools.bst
     (lib.mkIf serviceCfg.core-developer-tools.enable {
-      environment.systemPackages = removeExcluded [
-        pkgs.dconf-editor
-        pkgs.devhelp
-        pkgs.d-spy
-        pkgs.gnome-builder
-        pkgs.sysprof
-      ];
+      environment.systemPackages = developerToolsPackages;
+      services.dbus.packages = developerToolsPackages;
 
       services.sysprof.enable = notExcluded pkgs.sysprof;
     })
