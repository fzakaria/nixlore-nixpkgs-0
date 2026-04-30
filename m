From: "electria" <elec3137+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: add extraPackages
Date: Thu, 30 Apr 2026 03:29:26 +0000
Message-ID: <514937.patch.86f0a76d3a58@nixpkgs.nixlore.dev>
In-Reply-To: <514937@nixpkgs.nixlore.dev>
References: <514937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514937/commits/86f0a76d3a58a86cd7c5d2b0a4d3e3c8f8cda883
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 26 ++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 05a9deadf33e..359e0123c662 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -16,14 +16,34 @@ in
     useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
       default = true;
     };
+
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        alacritty
+        fuzzel
+        swaylock
+        brightnessctl
+
+        xwayland-satellite
+      ];
+      defaultText = lib.literalExpression ''
+        with pkgs; [ brightnessctl alacritty fuzzel swaylock ];
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [ brightnessctl alacritty fuzzel swaylock ];
+      '';
+      description = ''
+        Extra packages to be installed system wide.
+        By default, they're the packages used in the base configuration, plus xwayland-satellite for running X11 apps.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        environment.systemPackages = [
-          cfg.package
-        ];
+        environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
 
         # Required for xdg-desktop-portal-gnome's FileChooser to work properly
         services.dbus.packages = lib.mkIf cfg.useNautilus [
