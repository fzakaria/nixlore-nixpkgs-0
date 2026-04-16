From: =?utf-8?q?Rumle_Nordstr=C3=B8m?= <madsrumlenordstrom@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] memos: fixed broken module
Date: Thu, 16 Apr 2026 20:26:07 +0000
Message-ID: <510707.patch.f780b35c6615@nixpkgs.nixlore.dev>
In-Reply-To: <510707@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707/commits/f780b35c66157d644d6f95f74595c86c6bcb7836
X-GitHub-Login: rumlenordstroem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/memos.nix | 294 ++++++++++++--------------
 1 file changed, 139 insertions(+), 155 deletions(-)

diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
index 5e74931c579f..03d3f364a133 100644
--- a/nixos/modules/services/misc/memos.nix
+++ b/nixos/modules/services/misc/memos.nix
@@ -1,199 +1,183 @@
 {
   config,
-  options,
   pkgs,
   lib,
   ...
 }:
 let
   cfg = config.services.memos;
-  opt = options.services.memos;
-  envFileFormat = pkgs.formats.keyValue { };
 in
 {
   options.services.memos = {
-    enable = lib.mkEnableOption "Memos note-taking";
-    package = lib.mkPackageOption pkgs "Memos" {
-      default = "memos";
-    };
+    enable = lib.mkEnableOption "Memo, an open-source, self-hosted note-taking service.";
+
+    package = lib.mkPackageOption pkgs "Memos" { default = "memos"; };
 
-    openFirewall = lib.mkEnableOption "opening the ports in the firewall";
+    openFirewall = lib.mkEnableOption "Open ports in the firewall for the Memos web interface.";
 
     user = lib.mkOption {
       type = lib.types.str;
-      description = ''
-        The user to run Memos as.
-
-        ::: {.note}
-        If changing the default value, **you** are responsible of creating the corresponding user with [{option}`users.users`](#opt-users.users).
-        :::
-      '';
       default = "memos";
+      description = "User under which Memos runs.";
     };
 
     group = lib.mkOption {
       type = lib.types.str;
-      description = ''
-        The group to run Memos as.
-
-        ::: {.note}
-        If changing the default value, **you** are responsible of creating the corresponding group with [{option}`users.groups`](#opt-users.groups).
-        :::
-      '';
       default = "memos";
+      description = "Group under which Memos runs.";
     };
 
-    dataDir = lib.mkOption {
-      default = "/var/lib/memos/";
-      type = lib.types.path;
-      description = ''
-        Specifies the directory where Memos will store its data.
+    settings = {
+      demo = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Enable demo mode (MEMOS_DEMO).";
+      };
 
-        ::: {.note}
-        It will be automatically created with the permissions of [{option}`services.memos.user`](#opt-services.memos.user) and [{option}`services.memos.group`](#opt-services.memos.group).
-        :::
-      '';
-    };
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8081;
+        description = "HTTP port to listen on (MEMOS_PORT).";
+      };
 
-    settings = lib.mkOption {
-      type = envFileFormat.type;
-      description = ''
-        The environment variables to configure Memos.
-
-        ::: {.note}
-        At time of writing, there is no clear documentation about possible values.
-        It's possible to convert CLI flags into these variables.
-        Example : CLI flag "--unix-sock" converts to {env}`MEMOS_UNIX_SOCK`.
-        :::
-      '';
-      default = {
-        MEMOS_MODE = "prod";
-        MEMOS_ADDR = "127.0.0.1";
-        MEMOS_PORT = "5230";
-        MEMOS_DATA = cfg.dataDir;
-        MEMOS_DRIVER = "sqlite";
-        MEMOS_INSTANCE_URL = "http://localhost:5230";
+      address = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = "Bind address, empty means all interfaces (MEMOS_ADDR).";
       };
-      defaultText = lib.literalExpression ''
-        {
-          MEMOS_MODE = "prod";
-          MEMOS_ADDR = "127.0.0.1";
-          MEMOS_PORT = "5230";
-          MEMOS_DATA = config.${opt.dataDir};
-          MEMOS_DRIVER = "sqlite";
-          MEMOS_INSTANCE_URL = "http://localhost:5230";
-        }
-      '';
-    };
 
-    environmentFile = lib.mkOption {
-      type = lib.types.path;
-      description = ''
-        The environment file to use when starting Memos.
-
-        ::: {.note}
-        By default, generated from [](opt-${opt.settings}).
-        :::
-      '';
-      example = "/var/lib/memos/memos.env";
-      default = envFileFormat.generate "memos.env" cfg.settings;
-      defaultText = lib.literalMD ''
-        generated from {option}`${opt.settings}`
-      '';
+      unixSocket = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = "Path to the unix socket (MEMOS_UNIX_SOCK). Overrides MEMOS_ADDR and MEMOS_PORT.";
+      };
+
+      dataDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/memos";
+        description = "Data directory (MEMOS_DATA).";
+      };
+
+      databaseDriver = lib.mkOption {
+        type = lib.types.enum [
+          "sqlite"
+          "mysql"
+          "postgres"
+        ];
+        default = "sqlite";
+        description = "Database driver (MEMOS_DRIVER).";
+      };
+
+      databaseSourceName = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = "Database connection string (MEMOS_DSN).";
+      };
+
+      instanceUrl = lib.mkOption {
+        type = with lib.types; nullOr str;
+        default = null;
+        description = "Instance base URL (MEMOS_INSTANCE_URL).";
+      };
     };
   };
 
   config = lib.mkIf cfg.enable {
+    systemd = {
+      tmpfiles.settings."10-memos"."${cfg.settings.dataDir}".d = {
+        inherit (cfg) user group;
+        mode = "0750";
+      };
+
+      services.memos = {
+        description = "Memos, a privacy-first, lightweight note-taking solution";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          MEMOS_DEMO = if cfg.settings.demo then "true" else "false";
+          MEMOS_PORT = toString cfg.settings.port;
+          MEMOS_ADDR = lib.mkIf (cfg.settings.address != null) cfg.settings.address;
+          MEMOS_UNIX_SOCK = lib.mkIf (cfg.settings.unixSocket != null) cfg.settings.unixSocket;
+          MEMOS_DATA = toString cfg.settings.dataDir;
+          MEMOS_DRIVER = cfg.settings.databaseDriver;
+          MEMOS_DSN = lib.mkIf (cfg.settings.databaseSourceName != null) cfg.settings.databaseSourceName;
+          MEMOS_INSTANCE_URL = lib.mkIf (cfg.settings.instanceUrl != null) cfg.settings.instanceUrl;
+        };
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          Type = "simple";
+          Restart = "always";
+          RestartSec = 3;
+          ExecStart = "${lib.getExe cfg.package}";
+          LimitNOFILE = 65536;
+          NoNewPrivileges = true;
+          LockPersonality = true;
+          RemoveIPC = true;
+          ReadWritePaths = [
+            cfg.settings.dataDir
+          ];
+          ProtectSystem = "strict";
+          PrivateUsers = true;
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          UMask = "0077";
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          ProtectProc = "invisible";
+          SystemCallFilter = [
+            " " # This is needed to clear the SystemCallFilter existing definitions
+            "~@reboot"
+            "~@swap"
+            "~@obsolete"
+            "~@mount"
+            "~@module"
+            "~@debug"
+            "~@cpu-emulation"
+            "~@clock"
+            "~@raw-io"
+            "~@privileged"
+            "~@resources"
+          ];
+          CapabilityBoundingSet = [
+            " " # Reset all capabilities to an empty set
+          ];
+          RestrictAddressFamilies = [
+            " " # This is needed to clear the RestrictAddressFamilies existing definitions
+            "none" # Remove all addresses families
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          DevicePolicy = "closed";
+          ProtectKernelLogs = true;
+          SystemCallArchitectures = "native";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+        };
+      };
+    };
+
     users.users = lib.mkIf (cfg.user == "memos") {
-      ${cfg.user} = {
-        description = lib.mkDefault "Memos service user";
+      memos = {
+        inherit (cfg) group;
         isSystemUser = true;
-        group = cfg.group;
       };
     };
 
     users.groups = lib.mkIf (cfg.group == "memos") {
-      ${cfg.group} = { };
+      memos = { };
     };
 
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
-      cfg.port
+      cfg.settings.port
     ];
-
-    systemd.tmpfiles.settings."10-memos" = {
-      "${cfg.dataDir}" = {
-        d = {
-          mode = "0750";
-          user = cfg.user;
-          group = cfg.group;
-        };
-      };
-    };
-
-    systemd.services.memos = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      wants = [ "network.target" ];
-      description = "Memos, a privacy-first, lightweight note-taking solution";
-      serviceConfig = {
-        User = cfg.user;
-        Group = cfg.group;
-        Type = "simple";
-        RestartSec = 60;
-        LimitNOFILE = 65536;
-        NoNewPrivileges = true;
-        LockPersonality = true;
-        RemoveIPC = true;
-        ReadWritePaths = [
-          cfg.dataDir
-        ];
-        ProtectSystem = "strict";
-        PrivateUsers = true;
-        ProtectHome = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        ProtectHostname = true;
-        ProtectClock = true;
-        UMask = "0077";
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-        ProtectProc = "invisible";
-        SystemCallFilter = [
-          " " # This is needed to clear the SystemCallFilter existing definitions
-          "~@reboot"
-          "~@swap"
-          "~@obsolete"
-          "~@mount"
-          "~@module"
-          "~@debug"
-          "~@cpu-emulation"
-          "~@clock"
-          "~@raw-io"
-          "~@privileged"
-          "~@resources"
-        ];
-        CapabilityBoundingSet = [
-          " " # Reset all capabilities to an empty set
-        ];
-        RestrictAddressFamilies = [
-          " " # This is needed to clear the RestrictAddressFamilies existing definitions
-          "none" # Remove all addresses families
-          "AF_UNIX"
-          "AF_INET"
-          "AF_INET6"
-        ];
-        DevicePolicy = "closed";
-        ProtectKernelLogs = true;
-        SystemCallArchitectures = "native";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        EnvironmentFile = cfg.environmentFile;
-        ExecStart = lib.getExe cfg.package;
-      };
-    };
   };
 
-  meta.maintainers = [ lib.maintainers.M0ustach3 ];
+  meta.maintainers = [ lib.maintainers.m0ustach3 ];
 }
