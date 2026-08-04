From: "Euclid Projects" <e.hasanov.250194@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Enhance Budgie configuration with GTK defaults
Date: Tue, 04 Aug 2026 03:14:46 +0000
Message-ID: <549013.patch.c488770cfe90@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/c488770cfe90adb19f2bbca798deb570ff86da23
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added default GTK and cursor settings for Budgie desktop. Configured system packages and user service for applying defaults at login.
---
 .../modules/desktop/budgie-config.nix         | 107 ++++++++++--------
 1 file changed, 57 insertions(+), 50 deletions(-)

diff --git a/euclid-linux-3d/modules/desktop/budgie-config.nix b/euclid-linux-3d/modules/desktop/budgie-config.nix
index 53d73fb15a88..41739ab5e6de 100644
--- a/euclid-linux-3d/modules/desktop/budgie-config.nix
+++ b/euclid-linux-3d/modules/desktop/budgie-config.nix
@@ -1,56 +1,63 @@
-{ config, pkgs, lib, ... }: {
-  programs.dconf.profiles.user.databases = [{
-    settings = {
-      "com/solus-project/budgie-panel" = {
-        panels = [ "top-panel" "left-dock" ];
-      };
-      "com/solus-project/budgie-panel/panels/top-panel" = {
-        position = "top";
-        size = lib.gvariant.mkInt32 28;
-        transparency = "dynamic";
-        applets = [ "budgie-menu" "spacer" "notifications" "status" "clock" ];
-      };
-      "com/solus-project/budgie-panel/panels/left-dock" = {
-        position = "left";
-        size = lib.gvariant.mkInt32 48;
-        transparency = "dynamic";
-        autohide = "intelligent";
-        applets = [ "icon-tasklist" ];
-      };
-      "com/solus-project/budgie-panel/applets/icon-tasklist" = {
-        pinned-apps = [
-          "firefox.desktop"
-          "org.gnome.Nautilus.desktop"
-          "gnome-terminal.desktop"
-          "euclid-welcome.desktop"
-          "budgie-desktop-settings.desktop"
-          "ccsm.desktop"
-        ];
-      };
-      "org/gnome/desktop/interface" = {
-        gtk-theme = "Qogir";
-        icon-theme = "Euclid-3D";
-        cursor-theme = "Qogir";
-        color-scheme = "prefer-light";
-      };
-      "org/gnome/desktop/wm/preferences" = {
-        theme = "Emerald";
-      };
+{ config, pkgs, lib, ... }:
+
+{
+  # GTK and cursor defaults.
+  environment.sessionVariables = {
+    XDG_CURRENT_DESKTOP = "Budgie";
+    XDG_SESSION_DESKTOP = "budgie-desktop";
+    GTK_THEME = "Qogir";
+    XCURSOR_THEME = "Bibata-Modern-Classic";
+    XCURSOR_SIZE = "24";
+  };
+
+  environment.systemPackages = with pkgs; [
+    qogir-theme
+    qogir-icon-theme
+    bibata-cursors
+    dconf
+    glib
+  ];
+
+  programs.dconf.enable = true;
+
+  # Apply sensible defaults to the live user at login.
+  systemd.user.services.euclid-budgie-defaults = {
+    description = "Apply Euclid Budgie defaults";
+
+    wantedBy = [ "graphical-session.target" ];
+    after = [ "graphical-session.target" ];
+
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
     };
-  }];
 
-  environment.etc."compizconfig/Default.ini".text = ''
-    [core]
-    s0_active_plugins = core;ccp;move;resize;place;decoration;vpswitch;wall;expo;wobbly;3d;fade;scale;
-    s0_outputs = 1920x1080+0+0;
+    script = ''
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/interface/gtk-theme \
+        "'Qogir'"
+
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/interface/icon-theme \
+        "'Qogir'"
+
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/interface/cursor-theme \
+        "'Bibata-Modern-Classic'"
+
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/interface/color-scheme \
+        "'prefer-dark'"
 
-    [decoration]
-    s0_command = emerald --replace
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/interface/clock-show-weekday \
+        true
 
-    [cube]
-    s0_color = #ffffff
+      ${pkgs.dconf}/bin/dconf write \
+        /org/gnome/desktop/wm/preferences/button-layout \
+        "':minimize,maximize,close'"
 
-    [wobbly]
-    s0_friction = 3
-  '';
+      exit 0
+    '';
+  };
 }
