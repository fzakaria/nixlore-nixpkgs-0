From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/budgie: register budgie packages for dbus
Date: Mon, 09 Nov 2026 11:44:51 +0000
Message-ID: <585406.patch.18a6da4abd83@nixpkgs.nixlore.dev>
In-Reply-To: <585406@nixpkgs.nixlore.dev>
References: <585406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585406/commits/18a6da4abd835a9938d1267652db9aee58f43f73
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
 .../services/desktop-managers/budgie.nix      | 120 +++++++++---------
 1 file changed, 59 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
index 807d6b019b72..714b53a414f4 100644
--- a/nixos/modules/services/desktop-managers/budgie.nix
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -59,6 +59,63 @@ let
   };
 
   notExcluded = pkg: utils.disablePackageByName pkg config.environment.budgie.excludePackages;
+
+  budgiePackages =
+    with pkgs;
+    [
+      # Budgie Desktop.
+      budgie-backgrounds
+      budgie-control-center'
+      budgie-desktop-services
+      (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
+      budgie-desktop-view
+      budgie-session
+
+      # Required by Budgie Menu.
+      gnome-menus
+
+      # Required by Budgie Control Center.
+      zenity
+
+      # Provides `gsettings`.
+      glib
+
+      # Update user directories.
+      xdg-user-dirs
+    ]
+    ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
+    ++ (utils.removePackagesByName [
+      bluejay
+      nemo
+      eom
+      pluma
+      atril
+      engrampa
+      mate-calc
+      mate-system-monitor
+      vlc
+
+      # Supplemental tooling.
+      # See budgie-desktop's with-runtime-dependencies meson option.
+      gammastep
+      grim
+      killall
+      mesa-demos # eglinfo
+      slurp
+      swaybg
+      swayidle
+      wdisplays
+      wlopm
+
+      # Desktop themes.
+      qogir-theme
+      qogir-icon-theme
+      nixos-background-info
+
+      # Default settings.
+      nixos-gsettings-overrides
+    ] config.environment.budgie.excludePackages)
+    ++ cfg.sessionPath;
 in
 {
   meta.teams = [ lib.teams.budgie ];
@@ -160,62 +217,7 @@ in
     programs.labwc.enable = mkDefault true;
     programs.gtklock.enable = mkDefault true;
 
-    environment.systemPackages =
-      with pkgs;
-      [
-        # Budgie Desktop.
-        budgie-backgrounds
-        budgie-control-center'
-        budgie-desktop-services
-        (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
-        budgie-desktop-view
-        budgie-session
-
-        # Required by Budgie Menu.
-        gnome-menus
-
-        # Required by Budgie Control Center.
-        zenity
-
-        # Provides `gsettings`.
-        glib
-
-        # Update user directories.
-        xdg-user-dirs
-      ]
-      ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
-      ++ (utils.removePackagesByName [
-        bluejay
-        nemo
-        eom
-        pluma
-        atril
-        engrampa
-        mate-calc
-        mate-system-monitor
-        vlc
-
-        # Supplemental tooling.
-        # See budgie-desktop's with-runtime-dependencies meson option.
-        gammastep
-        grim
-        killall
-        mesa-demos # eglinfo
-        slurp
-        swaybg
-        swayidle
-        wdisplays
-        wlopm
-
-        # Desktop themes.
-        qogir-theme
-        qogir-icon-theme
-        nixos-background-info
-
-        # Default settings.
-        nixos-gsettings-overrides
-      ] config.environment.budgie.excludePackages)
-      ++ cfg.sessionPath;
+    environment.systemPackages = budgiePackages;
 
     # Both budgie-desktop-view and nemo defaults to this emulator.
     programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
@@ -288,11 +290,7 @@ in
     services.gnome.gnome-settings-daemon.enable = mkDefault true;
     services.gvfs.enable = mkDefault true;
 
-    # Register packages for DBus.
-    services.dbus.packages = [
-      budgie-control-center'
-      pkgs.budgie-desktop-services
-    ];
+    services.dbus.packages = budgiePackages;
 
     # Shell integration for MATE Terminal.
     programs.bash.vteIntegration = true;
