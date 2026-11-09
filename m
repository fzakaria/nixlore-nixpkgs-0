From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic: register cosmic packages for dbus
Date: Mon, 09 Nov 2026 11:56:38 +0000
Message-ID: <585410.patch.70aa8e37d22d@nixpkgs.nixlore.dev>
In-Reply-To: <585410@nixpkgs.nixlore.dev>
References: <585410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585410/commits/70aa8e37d22d5dcf60bc178382321f305defdc31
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
 .../services/desktop-managers/cosmic.nix      | 70 ++++++++++---------
 1 file changed, 37 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 6367414da6c9..ea64056c6029 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -46,6 +46,40 @@ let
       # cursor size and theme; like xwayland, it is looked up on $PATH.
       xrdb
     ];
+
+  cosmicPackages = utils.removePackagesByName (
+    corePkgs
+    ++ (
+      with pkgs;
+      [
+        adwaita-icon-theme
+        alsa-utils
+        cosmic-edit
+        cosmic-icons
+        cosmic-monitor
+        cosmic-player
+        cosmic-randr
+        cosmic-reader
+        cosmic-screenshot
+        cosmic-term
+        cosmic-viewer
+        cosmic-wallpapers
+        cosmic-sound-theme
+        glib
+        hicolor-icon-theme
+        networkmanagerapplet
+        playerctl
+        pop-icon-theme
+        pop-launcher
+        pulseaudio
+        xdg-user-dirs
+      ]
+      ++ lib.optionals config.services.flatpak.enable [
+        # User may have Flatpaks enabled but might not want the `cosmic-store` package.
+        cosmic-store
+      ]
+    )
+  ) config.environment.cosmic.excludePackages;
 in
 {
   meta.teams = [ lib.teams.cosmic ];
@@ -79,39 +113,7 @@ in
       "/share/cosmic-layouts"
       "/share/cosmic-themes"
     ];
-    environment.systemPackages = utils.removePackagesByName (
-      corePkgs
-      ++ (
-        with pkgs;
-        [
-          adwaita-icon-theme
-          alsa-utils
-          cosmic-edit
-          cosmic-icons
-          cosmic-monitor
-          cosmic-player
-          cosmic-randr
-          cosmic-reader
-          cosmic-screenshot
-          cosmic-term
-          cosmic-viewer
-          cosmic-wallpapers
-          cosmic-sound-theme
-          glib
-          hicolor-icon-theme
-          networkmanagerapplet
-          playerctl
-          pop-icon-theme
-          pop-launcher
-          pulseaudio
-          xdg-user-dirs
-        ]
-        ++ lib.optionals config.services.flatpak.enable [
-          # User may have Flatpaks enabled but might not want the `cosmic-store` package.
-          cosmic-store
-        ]
-      )
-    ) config.environment.cosmic.excludePackages;
+    environment.systemPackages = cosmicPackages;
 
     # Distro-wide defaults for graphical sessions
     services.graphical-desktop.enable = true;
@@ -133,6 +135,8 @@ in
 
     systemd.packages = [ pkgs.cosmic-session ];
 
+    services.dbus.packages = cosmicPackages;
+
     fonts.packages = with pkgs; [
       fira
       noto-fonts
