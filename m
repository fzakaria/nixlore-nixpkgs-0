From: "BulbaWarrior" <vladkalm49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blueman: define systemd services in nix
Date: Wed, 06 May 2026 10:05:06 +0000
Message-ID: <517250.patch.ebcb3d124842@nixpkgs.nixlore.dev>
In-Reply-To: <517250@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250/commits/ebcb3d1248423cbb74b8153f13e406ce60bfd2e9
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/blueman.nix | 74 +++++++++++++++++----
 1 file changed, 61 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 8f62dc6b05ae..3ba88d23b076 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -9,15 +9,33 @@ let
   cfg = config.services.blueman;
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "blueman" "withApplet" ]
+      [ "services" "blueman" "applet" "enable" ]
+    )
+  ];
   ###### interface
   options = {
     services.blueman = {
       enable = lib.mkEnableOption "blueman, a bluetooth manager";
 
-      withApplet = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = "Whether to spawn the Blueman tray applet.";
+      package = lib.mkPackageOption pkgs "blueman" { };
+      applet = {
+        enable = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Whether to spawn the Blueman tray applet.";
+        };
+
+        systemdTargets = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ "graphical-session.target" ];
+          example = [ "sway-session.target" ];
+          description = ''
+            The systemd targets that will automatically start the blueman applet service.
+          '';
+        };
       };
     };
   };
@@ -25,19 +43,49 @@ in
   ###### implementation
   config = lib.mkIf cfg.enable {
 
-    environment.systemPackages = [ pkgs.blueman ];
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd.user.services = {
+
+      # this is a bit awkward: we always want the service definition.
+      # If the applet is disabled, the service from the package will be loaded,
+      # but the service will not be started on startup, which is fine.
+      blueman-applet = lib.mkIf cfg.applet.enable {
+        description = "Blueman tray applet";
+
+        wantedBy = cfg.applet.systemdTargets;
+        partOf = cfg.applet.systemdTargets;
 
-    services.dbus.packages = [ pkgs.blueman ];
+        serviceConfig = {
+          Type = "dbus";
+          BusName = "org.blueman.Applet";
+          ExecStart = "${cfg.package}/bin/blueman-applet";
+          Restart = "on-failure";
+        };
+      };
+
+      blueman-manager = {
+        description = "Bluetooth Manager";
+
+        serviceConfig = {
+          Type = "dbus";
+          BusName = "org.blueman.Manager";
+          ExecStart = "${cfg.package}/bin/blueman-manager";
+        };
+      };
+    };
 
-    systemd.packages = [ pkgs.blueman ];
+    systemd.services.blueman-mechanism = {
+      description = "Bluetooth management mechanism";
+      wantedBy = [ "multi-user.target" ];
 
-    systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {
-      description = "Blueman tray applet";
-      wantedBy = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.blueman}/bin/blueman-applet";
-        Restart = "on-failure";
+        Type = "dbus";
+        KillMode = "process";
+        BusName = "org.blueman.Mechanism";
+        ExecStart = "${cfg.package}/libexec/blueman-mechanism";
       };
     };
   };
