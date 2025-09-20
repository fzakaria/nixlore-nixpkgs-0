From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: apply `openDefaultPorts` even if `enable` is `false`
Date: Sat, 20 Sep 2025 19:04:01 +0000
Message-ID: <444738.patch.ad65275323bf@nixpkgs.nixlore.dev>
In-Reply-To: <444738@nixpkgs.nixlore.dev>
References: <444738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444738/commits/ad65275323bfa53814ef1caa2e2e5f978064b4fb
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/syncthing.nix | 224 +++++++++---------
 1 file changed, 114 insertions(+), 110 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index aa4d08a7f74a..aa78d667e458 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -828,123 +828,127 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = !(cfg.overrideFolders && anyAutoAccept);
-        message = ''
-          services.syncthing.overrideFolders will delete auto-accepted folders
-          from the configuration, creating path conflicts.
-        '';
-      }
-    ];
-
-    networking.firewall = mkIf cfg.openDefaultPorts {
-      allowedTCPPorts = [ 22000 ];
-      allowedUDPPorts = [
-        21027
-        22000
+  config = mkMerge [
+    (mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = !(cfg.overrideFolders && anyAutoAccept);
+          message = ''
+            services.syncthing.overrideFolders will delete auto-accepted folders
+            from the configuration, creating path conflicts.
+          '';
+        }
       ];
-    };
 
-    environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
+      environment.systemPackages = [ cfg.package ];
+      systemd.packages = [ cfg.package ];
 
-    users.users = mkIf (cfg.systemService && cfg.user == defaultUser) {
-      ${defaultUser} = {
-        group = cfg.group;
-        home = cfg.dataDir;
-        createHome = true;
-        uid = config.ids.uids.syncthing;
-        description = "Syncthing daemon user";
+      users.users = mkIf (cfg.systemService && cfg.user == defaultUser) {
+        ${defaultUser} = {
+          group = cfg.group;
+          home = cfg.dataDir;
+          createHome = true;
+          uid = config.ids.uids.syncthing;
+          description = "Syncthing daemon user";
+        };
       };
-    };
 
-    users.groups = mkIf (cfg.systemService && cfg.group == defaultGroup) {
-      ${defaultGroup}.gid = config.ids.gids.syncthing;
-    };
+      users.groups = mkIf (cfg.systemService && cfg.group == defaultGroup) {
+        ${defaultGroup}.gid = config.ids.gids.syncthing;
+      };
 
-    systemd.services = {
-      # upstream reference:
-      # https://github.com/syncthing/syncthing/blob/main/etc/linux-systemd/system/syncthing%40.service
-      syncthing = mkIf cfg.systemService {
-        description = "Syncthing service";
-        after = [ "network.target" ];
-        environment = {
-          STNORESTART = "yes";
-          STNOUPGRADE = "yes";
-          inherit (cfg) all_proxy;
-        }
-        // config.networking.proxy.envVars;
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Restart = "on-failure";
-          SuccessExitStatus = "3 4";
-          RestartForceExitStatus = "3 4";
-          User = cfg.user;
-          Group = cfg.group;
-          ExecStartPre =
-            mkIf (cfg.cert != null || cfg.key != null)
-              "+${pkgs.writers.writeBash "syncthing-copy-keys" ''
-                install -dm700 -o ${cfg.user} -g ${cfg.group} ${cfg.configDir}
-                ${optionalString (cfg.cert != null) ''
-                  install -Dm644 -o ${cfg.user} -g ${cfg.group} ${toString cfg.cert} ${cfg.configDir}/cert.pem
-                ''}
-                ${optionalString (cfg.key != null) ''
-                  install -Dm600 -o ${cfg.user} -g ${cfg.group} ${toString cfg.key} ${cfg.configDir}/key.pem
-                ''}
-              ''}";
-          ExecStart =
-            let
-              args = lib.escapeShellArgs (
-                (lib.cli.toGNUCommandLine { } {
-                  "no-browser" = true;
-                  "gui-address" = (if isUnixGui then "unix://" else "") + cfg.guiAddress;
-                  "config" = cfg.configDir;
-                  "data" = cfg.databaseDir;
-                })
-                ++ cfg.extraFlags
-              );
-            in
-            "${lib.getExe cfg.package} ${args}";
-          MemoryDenyWriteExecute = true;
-          NoNewPrivileges = true;
-          PrivateDevices = true;
-          PrivateMounts = true;
-          PrivateTmp = true;
-          PrivateUsers = true;
-          ProtectControlGroups = true;
-          ProtectHostname = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          CapabilityBoundingSet = [
-            "~CAP_SYS_PTRACE"
-            "~CAP_SYS_ADMIN"
-            "~CAP_SETGID"
-            "~CAP_SETUID"
-            "~CAP_SETPCAP"
-            "~CAP_SYS_TIME"
-            "~CAP_KILL"
-          ];
+      systemd.services = {
+        # upstream reference:
+        # https://github.com/syncthing/syncthing/blob/main/etc/linux-systemd/system/syncthing%40.service
+        syncthing = mkIf cfg.systemService {
+          description = "Syncthing service";
+          after = [ "network.target" ];
+          environment = {
+            STNORESTART = "yes";
+            STNOUPGRADE = "yes";
+            inherit (cfg) all_proxy;
+          }
+          // config.networking.proxy.envVars;
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            Restart = "on-failure";
+            SuccessExitStatus = "3 4";
+            RestartForceExitStatus = "3 4";
+            User = cfg.user;
+            Group = cfg.group;
+            ExecStartPre =
+              mkIf (cfg.cert != null || cfg.key != null)
+                "+${pkgs.writers.writeBash "syncthing-copy-keys" ''
+                  install -dm700 -o ${cfg.user} -g ${cfg.group} ${cfg.configDir}
+                  ${optionalString (cfg.cert != null) ''
+                    install -Dm644 -o ${cfg.user} -g ${cfg.group} ${toString cfg.cert} ${cfg.configDir}/cert.pem
+                  ''}
+                  ${optionalString (cfg.key != null) ''
+                    install -Dm600 -o ${cfg.user} -g ${cfg.group} ${toString cfg.key} ${cfg.configDir}/key.pem
+                  ''}
+                ''}";
+            ExecStart =
+              let
+                args = lib.escapeShellArgs (
+                  (lib.cli.toGNUCommandLine { } {
+                    "no-browser" = true;
+                    "gui-address" = (if isUnixGui then "unix://" else "") + cfg.guiAddress;
+                    "config" = cfg.configDir;
+                    "data" = cfg.databaseDir;
+                  })
+                  ++ cfg.extraFlags
+                );
+              in
+              "${lib.getExe cfg.package} ${args}";
+            MemoryDenyWriteExecute = true;
+            NoNewPrivileges = true;
+            PrivateDevices = true;
+            PrivateMounts = true;
+            PrivateTmp = true;
+            PrivateUsers = true;
+            ProtectControlGroups = true;
+            ProtectHostname = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            CapabilityBoundingSet = [
+              "~CAP_SYS_PTRACE"
+              "~CAP_SYS_ADMIN"
+              "~CAP_SETGID"
+              "~CAP_SETUID"
+              "~CAP_SETPCAP"
+              "~CAP_SYS_TIME"
+              "~CAP_KILL"
+            ];
+          };
         };
-      };
-      syncthing-init = mkIf (cleanedConfig != { }) {
-        description = "Syncthing configuration updater";
-        requisite = [ "syncthing.service" ];
-        after = [ "syncthing.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        serviceConfig = {
-          User = cfg.user;
-          RemainAfterExit = true;
-          RuntimeDirectory = "syncthing-init";
-          Type = "oneshot";
-          ExecStart = updateConfig;
+        syncthing-init = mkIf (cleanedConfig != { }) {
+          description = "Syncthing configuration updater";
+          requisite = [ "syncthing.service" ];
+          after = [ "syncthing.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          serviceConfig = {
+            User = cfg.user;
+            RemainAfterExit = true;
+            RuntimeDirectory = "syncthing-init";
+            Type = "oneshot";
+            ExecStart = updateConfig;
+          };
         };
       };
-    };
-  };
+    })
+
+    (mkIf cfg.openDefaultPorts {
+      networking.firewall = {
+        allowedTCPPorts = [ 22000 ];
+        allowedUDPPorts = [
+          21027
+          22000
+        ];
+      };
+    })
+  ];
 }
