From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/cpupower-gui: add package option
Date: Fri, 21 Aug 2026 11:55:24 +0000
Message-ID: <555034.patch.376121f6b4dc@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/376121f6b4dcfa64c0a5bb0fee7d64354416526c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch enable over to mkEnableOption.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 .../services/desktops/cpupower-gui.nix        | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
index 1a6a371d3fad..0a4cbf2a11d5 100644
--- a/nixos/modules/services/desktops/cpupower-gui.nix
+++ b/nixos/modules/services/desktops/cpupower-gui.nix
@@ -10,29 +10,21 @@ in
 {
   options = {
     services.cpupower-gui = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = ''
-          Enables dbus/systemd service needed by cpupower-gui.
-          These services are responsible for retrieving and modifying cpu power
-          saving settings.
-        '';
-      };
+      enable = lib.mkEnableOption "cpupower-gui, along with the D-Bus and systemd services it uses to retrieve and modify CPU power saving settings";
+      package = lib.mkPackageOption pkgs "cpupower-gui" { };
     };
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.cpupower-gui ];
-    services.dbus.packages = [ pkgs.cpupower-gui ];
+    environment.systemPackages = [ cfg.package ];
+    services.dbus.packages = [ cfg.package ];
     systemd.user = {
       services.cpupower-gui-user = {
         description = "Apply cpupower-gui config at user login";
         wantedBy = [ "graphical-session.target" ];
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${pkgs.cpupower-gui}/bin/cpupower-gui config";
+          ExecStart = "${lib.getExe cfg.package} config";
         };
       };
     };
@@ -42,7 +34,7 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${pkgs.cpupower-gui}/bin/cpupower-gui config";
+          ExecStart = "${lib.getExe cfg.package} config";
         };
       };
       cpupower-gui-helper = {
@@ -51,7 +43,7 @@ in
         serviceConfig = {
           Type = "dbus";
           BusName = "org.rnd2.cpupower_gui.helper";
-          ExecStart = "${pkgs.cpupower-gui}/lib/cpupower-gui/cpupower-gui-helper";
+          ExecStart = "${cfg.package}/lib/cpupower-gui/cpupower-gui-helper";
         };
       };
     };
