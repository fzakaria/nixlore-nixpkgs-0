From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xfce: register xfce packages for dbus
Date: Mon, 09 Nov 2026 14:07:14 +0000
Message-ID: <585486.patch.380271ead0a4@nixpkgs.nixlore.dev>
In-Reply-To: <585486@nixpkgs.nixlore.dev>
References: <585486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585486/commits/380271ead0a49f9280555528fc1dc3a158d4648b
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
 .../services/x11/desktop-managers/xfce.nix    | 118 +++++++++---------
 1 file changed, 61 insertions(+), 57 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index d448f10cdfa8..4f732189230e 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -12,6 +12,64 @@ let
   cfg = config.services.xserver.desktopManager.xfce;
   excludePackages = config.environment.xfce.excludePackages;
 
+  xfcePackages = utils.removePackagesByName (
+    with pkgs;
+    [
+      glib # for gsettings
+      gtk3.out # gtk-update-icon-cache
+
+      gnome-themes-extra
+      adwaita-icon-theme
+      hicolor-icon-theme
+      tango-icon-theme
+      xfce4-icon-theme
+
+      desktop-file-utils
+      shared-mime-info # for update-mime-database
+
+      # For a polkit authentication agent
+      polkit_gnome
+
+      # Needed by Xfce's xinitrc script
+      xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+
+      xfce4-exo
+      garcon
+      libxfce4ui
+
+      mousepad
+      parole
+      ristretto
+      xfce4-appfinder
+      xfce4-notifyd
+      xfce4-screenshooter
+      xfce4-session
+      xfce4-settings
+      xfce4-taskmanager
+      xfce4-terminal
+    ]
+    # TODO: NetworkManager doesn't belong here
+    ++ lib.optional config.networking.networkmanager.enable networkmanagerapplet
+    ++ lib.optional config.powerManagement.enable xfce4-power-manager
+    ++ lib.optionals (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) [
+      pavucontrol
+      # volume up/down keys support:
+      # xfce4-pulseaudio-plugin includes all the functionalities of xfce4-volumed-pulse
+      # but can only be used with xfce4-panel, so for no-desktop usage we still include
+      # xfce4-volumed-pulse
+      (if cfg.noDesktop then xfce4-volumed-pulse else xfce4-pulseaudio-plugin)
+    ]
+    ++ lib.optionals cfg.enableXfwm [
+      xfwm4
+      xfwm4-themes
+    ]
+    ++ lib.optionals (!cfg.noDesktop) [
+      xfce4-panel
+      xfdesktop
+    ]
+    ++ lib.optional cfg.enableScreensaver xfce4-screensaver
+  ) excludePackages;
+
 in
 {
   meta = {
@@ -108,63 +166,9 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = utils.removePackagesByName (
-      with pkgs;
-      [
-        glib # for gsettings
-        gtk3.out # gtk-update-icon-cache
-
-        gnome-themes-extra
-        adwaita-icon-theme
-        hicolor-icon-theme
-        tango-icon-theme
-        xfce4-icon-theme
-
-        desktop-file-utils
-        shared-mime-info # for update-mime-database
-
-        # For a polkit authentication agent
-        polkit_gnome
-
-        # Needed by Xfce's xinitrc script
-        xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-
-        xfce4-exo
-        garcon
-        libxfce4ui
-
-        mousepad
-        parole
-        ristretto
-        xfce4-appfinder
-        xfce4-notifyd
-        xfce4-screenshooter
-        xfce4-session
-        xfce4-settings
-        xfce4-taskmanager
-        xfce4-terminal
-      ]
-      # TODO: NetworkManager doesn't belong here
-      ++ lib.optional config.networking.networkmanager.enable networkmanagerapplet
-      ++ lib.optional config.powerManagement.enable xfce4-power-manager
-      ++ lib.optionals (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) [
-        pavucontrol
-        # volume up/down keys support:
-        # xfce4-pulseaudio-plugin includes all the functionalities of xfce4-volumed-pulse
-        # but can only be used with xfce4-panel, so for no-desktop usage we still include
-        # xfce4-volumed-pulse
-        (if cfg.noDesktop then xfce4-volumed-pulse else xfce4-pulseaudio-plugin)
-      ]
-      ++ lib.optionals cfg.enableXfwm [
-        xfwm4
-        xfwm4-themes
-      ]
-      ++ lib.optionals (!cfg.noDesktop) [
-        xfce4-panel
-        xfdesktop
-      ]
-      ++ lib.optional cfg.enableScreensaver xfce4-screensaver
-    ) excludePackages;
+    environment.systemPackages = xfcePackages;
+
+    services.dbus.packages = xfcePackages;
 
     programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-gnome3;
     programs.xfconf.enable = true;
