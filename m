From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: add nautilus to systemPackages
Date: Fri, 14 Nov 2025 08:29:05 +0000
Message-ID: <461501.patch.ac518ed16b15@nixpkgs.nixlore.dev>
In-Reply-To: <461501@nixpkgs.nixlore.dev>
References: <461501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461501/commits/ac518ed16b15a950c61d6d12bfa8036b80901401
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 4092969a3e45..b571326acd9b 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -12,12 +12,22 @@ in
     enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
 
     package = lib.mkPackageOption pkgs "niri" { };
+
+    useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
-        environment.systemPackages = [ cfg.package ];
+        environment.systemPackages = [
+          cfg.package
+        ]
+        # Required for xdg-desktop-portal-gnome's FileChooser to work properly
+        ++ lib.optionals cfg.useNautilus [
+          pkgs.nautilus
+        ];
 
         services = {
           displayManager.sessionPackages = [ cfg.package ];
@@ -34,6 +44,10 @@ in
 
           configPackages = [ cfg.package ];
 
+          config.niri = lib.mkIf (!cfg.useNautilus) {
+            "org.freedesktop.impl.portal.FileChooser" = lib.mkDefault "gtk";
+          };
+
           # Recommended by upstream, required for screencast support
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
           extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
