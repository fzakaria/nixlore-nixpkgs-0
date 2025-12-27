From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openntpd: no reason to double-fork
Date: Sat, 27 Dec 2025 21:32:01 +0000
Message-ID: <474634.patch.f26d4c26089e@nixpkgs.nixlore.dev>
In-Reply-To: <474634@nixpkgs.nixlore.dev>
References: <474634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474634/commits/f26d4c26089e27ef471d5e0a2a5128235e522574
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of double-forking and tracking pid files, let it run in the
foreground and log to stderr like all well-behaving daemons do.

Also:
 - create an empty drift file if it doesn't exist to silence a warning
 - drop `with lib;`
 - we don't need to pollute the global namespace by having using
 `/etc/ntpd.conf` when we can simply pass the path to the daemon
 - use `servers` instead of `server` so we try all rather than just one
 when passed host names that resolve to multiple addresses such as those
 offered by pool.ntp.org
---
 .../services/networking/ntp/openntpd.nix      | 58 +++++++++++--------
 1 file changed, 33 insertions(+), 25 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/openntpd.nix b/nixos/modules/services/networking/ntp/openntpd.nix
index 8d7eebde8cdc..c97d2e021a30 100644
--- a/nixos/modules/services/networking/ntp/openntpd.nix
+++ b/nixos/modules/services/networking/ntp/openntpd.nix
@@ -6,20 +6,25 @@
   ...
 }:
 
-with lib;
-
 let
   cfg = config.services.openntpd;
 
   package = pkgs.openntpd_nixos;
 
-  configFile = ''
-    ${concatStringsSep "\n" (map (s: "server ${s}") cfg.servers)}
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkForce
+    mkOption
+    literalExpression
+    types
+    ;
+
+  configFile = pkgs.writeText "ntpd.conf" ''
+    ${builtins.concatStringsSep "\n" (map (s: "servers ${s}") cfg.servers)}
     ${cfg.extraConfig}
   '';
 
-  pidFile = "/run/openntpd.pid";
-
 in
 {
   ###### interface
@@ -66,8 +71,6 @@ in
     # Add ntpctl to the environment for status checking
     environment.systemPackages = [ package ];
 
-    environment.etc."ntpd.conf".text = configFile;
-
     users.users.ntp = {
       isSystemUser = true;
       group = "ntp";
@@ -76,24 +79,29 @@ in
     };
     users.groups.ntp = { };
 
-    systemd.services.openntpd = {
-      description = "OpenNTP Server";
-      wantedBy = [ "multi-user.target" ];
-      wants = [
-        "network-online.target"
-        "time-sync.target"
-      ];
-      before = [ "time-sync.target" ];
-      after = [
-        "dnsmasq.service"
-        "bind.service"
-        "network-online.target"
-      ];
-      serviceConfig = {
-        ExecStart = "${package}/sbin/ntpd -p ${pidFile} ${cfg.extraOptions}";
-        Type = "forking";
-        PIDFile = pidFile;
+    systemd = {
+      services.openntpd = {
+        description = "OpenNTP Server";
+        wantedBy = [ "multi-user.target" ];
+        wants = [
+          "network-online.target"
+          "time-sync.target"
+        ];
+        before = [ "time-sync.target" ];
+        after = [
+          "dnsmasq.service"
+          "bind.service"
+          "network-online.target"
+        ];
+        serviceConfig = {
+          ExecStart = "${package}/sbin/ntpd -d -f ${configFile} ${cfg.extraOptions}";
+          Type = "exec";
+        };
       };
+
+      tmpfiles.rules = [
+        "f /var/db/ntpd.drift 0600 root root - 0.000"
+      ];
     };
   };
 }
