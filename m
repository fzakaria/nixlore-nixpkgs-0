From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hyprland: make module and package withUWSM work
Date: Sat, 31 Oct 2026 12:09:25 +0000
Message-ID: <581387.patch.2864ba24960d@nixpkgs.nixlore.dev>
In-Reply-To: <581387@nixpkgs.nixlore.dev>
References: <581387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581387/commits/2864ba24960d605b99cf5b81fcefbe99dcd73a71
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise hydra cache mismatch.

Fixes #581197

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/programs/wayland/hyprland.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 5b89dd1b2ad3..d15c6e373881 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -9,6 +9,19 @@ let
   cfg = config.programs.hyprland;
 
   wayland-lib = import ./lib.nix { inherit lib; };
+
+  hyprlandSessionPackage =
+    if cfg.withUWSM then
+      cfg.package
+    else
+      pkgs.symlinkJoin {
+        name = "${cfg.package.name}-no-uwsm";
+        paths = [ cfg.package ];
+        postBuild = ''
+          rm -f "$out/share/wayland-sessions/hyprland-uwsm.desktop"
+        '';
+        passthru.providedSessions = [ "hyprland" ];
+      };
 in
 {
   options.programs.hyprland = {
@@ -30,7 +43,6 @@ in
           p:
           wayland-lib.genFinalPackage p {
             enableXWayland = cfg.xwayland.enable;
-            withUWSM = cfg.withUWSM;
           };
       };
 
@@ -86,7 +98,7 @@ in
         };
 
         # To make the Hyprland session available in DM
-        services.displayManager.sessionPackages = [ cfg.package ];
+        services.displayManager.sessionPackages = [ hyprlandSessionPackage ];
 
         systemd = lib.mkIf cfg.systemd.setPath.enable {
           user.settings.Manager = {
