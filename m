From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nm-applet: add package option
Date: Thu, 12 Feb 2026 14:59:30 +0000
Message-ID: <489811.patch.abf15dd573dc@nixpkgs.nixlore.dev>
In-Reply-To: <489811@nixpkgs.nixlore.dev>
References: <489811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489811/commits/abf15dd573dcbb2e2499755fb636a0cc0dec3438
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nm-applet.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nm-applet.nix b/nixos/modules/programs/nm-applet.nix
index 285e0a896280..7aecbadd2ebf 100644
--- a/nixos/modules/programs/nm-applet.nix
+++ b/nixos/modules/programs/nm-applet.nix
@@ -5,6 +5,9 @@
   ...
 }:
 
+let
+  cfg = config.programs.nm-applet;
+in
 {
   meta = {
     maintainers = lib.teams.freedesktop.members;
@@ -21,15 +24,19 @@
         It is needed for Appindicator environments, like Enlightenment.
       '';
     };
+
+    package = lib.mkPackageOption pkgs "networkmanagerapplet" { };
   };
 
-  config = lib.mkIf config.programs.nm-applet.enable {
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
     systemd.user.services.nm-applet = {
       description = "Network manager applet";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       after = [ "graphical-session.target" ];
-      serviceConfig.ExecStart = "${pkgs.networkmanagerapplet}/bin/nm-applet ${lib.optionalString config.programs.nm-applet.indicator "--indicator"}";
+      serviceConfig.ExecStart = "${cfg.package}/bin/nm-applet ${lib.optionalString cfg.indicator "--indicator"}";
     };
 
     services.dbus.packages = [ pkgs.gcr ];
