From: "Lyra Aranha" <git@lazulyra.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mango: rename from mangowc
Date: Mon, 06 Jul 2026 18:04:37 +0000
Message-ID: <539030.patch.2822a3accefa@nixpkgs.nixlore.dev>
In-Reply-To: <539030@nixpkgs.nixlore.dev>
References: <539030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539030/commits/2822a3accefae3a31d852b14a6633ff490d7565b
X-GitHub-Login: lazulyra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 +-
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/wayland/mango.nix      | 54 +++++++++++++++++++
 nixos/modules/programs/wayland/mangowc.nix    | 50 -----------------
 4 files changed, 56 insertions(+), 52 deletions(-)
 create mode 100644 nixos/modules/programs/wayland/mango.nix
 delete mode 100644 nixos/modules/programs/wayland/mangowc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 0da2ba935bcc..753c7db34344 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -84,7 +84,7 @@
 
 - [PdfDing](https://www.pdfding.com/), manage, view and edit your PDFs seamlessly on all your devices wherever you are. Available as [services.pdfding](#opt-services.pdfding.enable).
 
-- [mangowc](https://github.com/DreamMaoMao/mangowc), a lightweight and feature-rich Wayland compositor based on dwl. Available as [programs.mangowc](#opt-programs.mangowc.enable).
+- [mangowc](https://github.com/DreamMaoMao/mangowc), a lightweight and feature-rich Wayland compositor based on dwl. Available as [programs.mangowc](#opt-programs.mango.enable).
 
 - [reaction](https://reaction.ppom.me/), a daemon that scans program outputs for repeated patterns, and takes action. A common usage is to scan ssh and webserver logs, and to ban hosts that cause multiple authentication errors. A modern alternative to fail2ban. Available as [services.reaction](#opt-services.reaction.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c360229753f..cec2bc3f7b27 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -352,7 +352,7 @@
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/labwc.nix
-  ./programs/wayland/mangowc.nix
+  ./programs/wayland/mango.nix
   ./programs/wayland/miracle-wm.nix
   ./programs/wayland/niri.nix
   ./programs/wayland/river.nix
diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
new file mode 100644
index 000000000000..32066a84d703
--- /dev/null
+++ b/nixos/modules/programs/wayland/mango.nix
@@ -0,0 +1,54 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.mango;
+in
+{
+  options.programs.mango = {
+    enable = lib.mkEnableOption "Mango, a Wayland compositor based on dwl and scenefx";
+
+    package = lib.mkPackageOption pkgs "mango" {
+      default = [ "mango" ];
+      example = "pkgs.mango.override { enableXWayland = false; }";
+    };
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "mangowc" ] [ "programs" "mango" ])
+  ];
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Necessary Wayland plumbing
+    xdg.portal = {
+      enable = true;
+
+      extraPortals = with pkgs; [
+        xdg-desktop-portal-wlr
+        xdg-desktop-portal-gtk
+      ];
+
+      config.mango = {
+        default = [
+          "gtk"
+        ];
+
+        "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
+        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
+        "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
+
+        # wlr does not have this interface, let gtk handle
+        "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
+      };
+    };
+
+    # Set up the session for Display Managers (GDM, SDDM, etc.)
+    services.displayManager.sessionPackages = [ cfg.package ];
+  };
+}
diff --git a/nixos/modules/programs/wayland/mangowc.nix b/nixos/modules/programs/wayland/mangowc.nix
deleted file mode 100644
index 18744f0e8b4d..000000000000
--- a/nixos/modules/programs/wayland/mangowc.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.mangowc;
-in
-{
-  options.programs.mangowc = {
-    enable = lib.mkEnableOption "MangoWC, a Wayland compositor based on dwl and scenefx";
-
-    package = lib.mkPackageOption pkgs "mangowc" {
-      default = [ "mangowc" ];
-      example = "pkgs.mangowc.override { enableXWayland = false; }";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    # Necessary Wayland plumbing
-    xdg.portal = {
-      enable = true;
-
-      extraPortals = with pkgs; [
-        xdg-desktop-portal-wlr
-        xdg-desktop-portal-gtk
-      ];
-
-      config.mango = {
-        default = [
-          "gtk"
-        ];
-
-        "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
-        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
-        "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
-
-        # wlr does not have this interface, let gtk handle
-        "org.freedesktop.impl.portal.Inhibit" = [ "gtk" ];
-      };
-    };
-
-    # Set up the session for Display Managers (GDM, SDDM, etc.)
-    services.displayManager.sessionPackages = [ cfg.package ];
-  };
-}
