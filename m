From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mate: register mate packages for dbus
Date: Mon, 09 Nov 2026 13:40:53 +0000
Message-ID: <585469.patch.fa7539f0c4ec@nixpkgs.nixlore.dev>
In-Reply-To: <585469@nixpkgs.nixlore.dev>
References: <585469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585469/commits/fa7539f0c4ec8604083500e7c77ddea76f500391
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
 .../services/x11/desktop-managers/mate.nix    | 108 +++++++++---------
 1 file changed, 56 insertions(+), 52 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index be5ed185e68d..57f1756ea3fd 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -13,6 +13,59 @@ let
   xcfg = config.services.xserver;
   cfg = xcfg.desktopManager.mate;
 
+  matePackages = utils.removePackagesByName (with pkgs; [
+    # Base packages.
+    libmatekbd
+    libmatemixer
+    libmateweather
+    marco
+    mate-common
+    mate-control-center
+    mate-desktop
+    mate-icon-theme
+    mate-menus
+    mate-notification-daemon
+    mate-polkit
+    mate-session-manager
+    mate-settings-daemon
+    mate-settings-daemon-wrapped
+    mate-themes
+
+    # Extra packages.
+    atril
+    caja-extensions # for caja-sendto
+    engrampa
+    eom
+    mate-applets
+    mate-backgrounds
+    mate-calc
+    mate-indicator-applet
+    mate-media
+    mate-netbook
+    mate-power-manager
+    mate-screensaver
+    mate-system-monitor
+    mate-terminal
+    mate-user-guide
+    # mate-user-share
+    mate-utils
+    mozo
+    pluma
+
+    (caja-with-extensions.override {
+      extensions = cfg.extraCajaExtensions;
+    })
+    (mate-panel-with-applets.override {
+      applets = cfg.extraPanelApplets;
+    })
+    desktop-file-utils
+    glib
+    gtk3.out
+    shared-mime-info
+    xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+    yelp # for 'Contents' in 'Help' menus
+  ]) config.environment.mate.excludePackages;
+
 in
 
 {
@@ -70,58 +123,9 @@ in
       # Debugging
       environment.sessionVariables.MATE_SESSION_DEBUG = mkIf cfg.debug "1";
 
-      environment.systemPackages = utils.removePackagesByName (with pkgs; [
-        # Base packages.
-        libmatekbd
-        libmatemixer
-        libmateweather
-        marco
-        mate-common
-        mate-control-center
-        mate-desktop
-        mate-icon-theme
-        mate-menus
-        mate-notification-daemon
-        mate-polkit
-        mate-session-manager
-        mate-settings-daemon
-        mate-settings-daemon-wrapped
-        mate-themes
-
-        # Extra packages.
-        atril
-        caja-extensions # for caja-sendto
-        engrampa
-        eom
-        mate-applets
-        mate-backgrounds
-        mate-calc
-        mate-indicator-applet
-        mate-media
-        mate-netbook
-        mate-power-manager
-        mate-screensaver
-        mate-system-monitor
-        mate-terminal
-        mate-user-guide
-        # mate-user-share
-        mate-utils
-        mozo
-        pluma
-
-        (caja-with-extensions.override {
-          extensions = cfg.extraCajaExtensions;
-        })
-        (mate-panel-with-applets.override {
-          applets = cfg.extraPanelApplets;
-        })
-        desktop-file-utils
-        glib
-        gtk3.out
-        shared-mime-info
-        xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-        yelp # for 'Contents' in 'Help' menus
-      ]) config.environment.mate.excludePackages;
+      environment.systemPackages = matePackages;
+
+      services.dbus.packages = matePackages;
 
       programs.dconf.enable = true;
       # Shell integration for VTE terminals
