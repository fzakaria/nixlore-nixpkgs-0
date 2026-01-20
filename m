From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] module/stalwart: add guards against data loss
Date: Tue, 20 Jan 2026 00:43:26 +0000
Message-ID: <481815.patch.f80dce8801b8@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815/commits/f80dce8801b869d434693ccedd6a1122fb198f43
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* if `stateVersion` < 26.05, will fallback to previous defaults
* add new options to configure `user:group` ownership of service
* address review comments:
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710218047
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710223058
---
 nixos/modules/services/mail/stalwart.nix | 41 ++++++++++++++++++------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 5d1263bd794d..72e4d35e7eb2 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -9,6 +9,7 @@ let
   configFormat = pkgs.formats.toml { };
   configFile = configFormat.generate "stalwart.toml" cfg.settings;
   useLegacyStorage = lib.versionOlder config.system.stateVersion "24.11";
+  useLegacyDefault = lib.versionOlder config.system.stateVersion "26.05";
 
   parsePorts =
     listeners:
@@ -53,12 +54,28 @@ in
 
     dataDir = lib.mkOption {
       type = lib.types.path;
-      default = "/var/lib/stalwart";
+      default = if useLegacyDefault then "/var/lib/stalwart-mail" else "/var/lib/stalwart";
       description = ''
         Data directory for stalwart
       '';
     };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = if useLegacyDefault then "stalwart-mail" else "stalwart";
+      description = ''
+        User ownership of service
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = if useLegacyDefault then "stalwart-mail" else "stalwart";
+      description = ''
+        Group ownership of service
+      '';
+    };
+
     credentials = lib.mkOption {
       description = ''
         Credentials envs used to configure Stalwart secrets.
@@ -147,15 +164,19 @@ in
     # service is restarted on a potentially large number of files.
     # That would cause unnecessary and unwanted delays.
     users = {
-      groups.stalwart = { };
-      users.stalwart = {
-        isSystemUser = true;
-        group = "stalwart";
+      groups = {
+        ${cfg.group} = { };
+      };
+      users = {
+        ${cfg.user} = {
+          isSystemUser = true;
+          group = "${cfg.group}";
+        };
       };
     };
 
     systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - stalwart stalwart - -"
+      "d '${cfg.dataDir}' - '${cfg.user}' '${cfg.group}' - -"
     ];
 
     systemd = {
@@ -195,12 +216,12 @@ in
           ReadWritePaths = [
             cfg.dataDir
           ];
-          CacheDirectory = "stalwart";
-          StateDirectory = "stalwart";
+          CacheDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
+          StateDirectory = if useLegacyDefault then "stalwart-mail" else "stalwart";
 
           # Upstream uses "stalwart" as the username since 0.12.0
-          User = "stalwart";
-          Group = "stalwart";
+          User = if useLegacyDefault then "stalwart-mail" else "${cfg.user}";
+          Group = if useLegacyDefault then "stalwart-mail" else "${cfg.group}";
 
           # Bind standard privileged ports
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
