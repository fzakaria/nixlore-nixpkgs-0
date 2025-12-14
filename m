From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/vaultwarden: format
Date: Sun, 14 Dec 2025 02:26:44 +0000
Message-ID: <470584.patch.099ba95a4db0@nixpkgs.nixlore.dev>
In-Reply-To: <470584@nixpkgs.nixlore.dev>
References: <470584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470584/commits/099ba95a4db01c248a0cec0530499f01647321e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 595b301a8d5a0019898c01b67f15cd556b7501e0)
---
 .../services/security/vaultwarden/default.nix | 172 +++++++++---------
 1 file changed, 88 insertions(+), 84 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 5bcd5eee6324..c2778b535d13 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -212,98 +212,102 @@ in
       }
     ];
 
-    users.users.vaultwarden = {
-      inherit group;
-      isSystemUser = true;
-    };
-    users.groups.vaultwarden = { };
-
-    systemd.services.vaultwarden = {
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-      path = with pkgs; [ openssl ];
-      serviceConfig = {
-        User = user;
-        Group = group;
-        EnvironmentFile = [ configFile ] ++ cfg.environmentFile;
-        ExecStart = lib.getExe vaultwarden;
-        LimitNOFILE = "1048576";
-        CapabilityBoundingSet = [ "" ];
-        DeviceAllow = [ "" ];
-        DevicePolicy = "closed";
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = !useSendmail;
-        PrivateDevices = !useSendmail;
-        PrivateTmp = true;
-        PrivateUsers = !useSendmail;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "noaccess";
-        ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        inherit StateDirectory;
-        StateDirectoryMode = "0700";
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-        ]
-        ++ lib.optionals (!useSendmail) [
-          "~@privileged"
-        ];
-        Restart = "always";
-        UMask = "0077";
+    systemd = {
+      services.vaultwarden = {
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        path = with pkgs; [ openssl ];
+        serviceConfig = {
+          User = user;
+          Group = group;
+          EnvironmentFile = [ configFile ] ++ cfg.environmentFile;
+          ExecStart = lib.getExe vaultwarden;
+          LimitNOFILE = "1048576";
+          CapabilityBoundingSet = [ "" ];
+          DeviceAllow = [ "" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = !useSendmail;
+          PrivateDevices = !useSendmail;
+          PrivateTmp = true;
+          PrivateUsers = !useSendmail;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "noaccess";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          inherit StateDirectory;
+          StateDirectoryMode = "0700";
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+          ]
+          ++ lib.optionals (!useSendmail) [
+            "~@privileged"
+          ];
+          Restart = "always";
+          UMask = "0077";
+        };
+        wantedBy = [ "multi-user.target" ];
       };
-      wantedBy = [ "multi-user.target" ];
-    };
 
-    systemd.services.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
-      description = "Backup vaultwarden";
-      environment = {
-        DATA_FOLDER = dataDir;
-        BACKUP_FOLDER = cfg.backupDir;
+      services.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
+        description = "Backup vaultwarden";
+        environment = {
+          DATA_FOLDER = dataDir;
+          BACKUP_FOLDER = cfg.backupDir;
+        };
+        path = with pkgs; [ sqlite ];
+        # if both services are started at the same time, vaultwarden fails with "database is locked"
+        before = [ "vaultwarden.service" ];
+        serviceConfig = {
+          SyslogIdentifier = "backup-vaultwarden";
+          Type = "oneshot";
+          User = lib.mkDefault user;
+          Group = lib.mkDefault group;
+          ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
+        };
+        wantedBy = [ "multi-user.target" ];
       };
-      path = with pkgs; [ sqlite ];
-      # if both services are started at the same time, vaultwarden fails with "database is locked"
-      before = [ "vaultwarden.service" ];
-      serviceConfig = {
-        SyslogIdentifier = "backup-vaultwarden";
-        Type = "oneshot";
-        User = lib.mkDefault user;
-        Group = lib.mkDefault group;
-        ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
+
+      timers.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
+        description = "Backup vaultwarden on time";
+        timerConfig = {
+          OnCalendar = lib.mkDefault "23:00";
+          Persistent = "true";
+          Unit = "backup-vaultwarden.service";
+        };
+        wantedBy = [ "multi-user.target" ];
       };
-      wantedBy = [ "multi-user.target" ];
-    };
 
-    systemd.timers.backup-vaultwarden = lib.mkIf (cfg.backupDir != null) {
-      description = "Backup vaultwarden on time";
-      timerConfig = {
-        OnCalendar = lib.mkDefault "23:00";
-        Persistent = "true";
-        Unit = "backup-vaultwarden.service";
+      tmpfiles.settings = lib.mkIf (cfg.backupDir != null) {
+        "10-vaultwarden".${cfg.backupDir}.d = {
+          inherit user group;
+          mode = "0770";
+        };
       };
-      wantedBy = [ "multi-user.target" ];
     };
 
-    systemd.tmpfiles.settings = lib.mkIf (cfg.backupDir != null) {
-      "10-vaultwarden".${cfg.backupDir}.d = {
-        inherit user group;
-        mode = "0770";
+    users = {
+      groups.vaultwarden = { };
+      users.vaultwarden = {
+        inherit group;
+        isSystemUser = true;
       };
     };
   };
