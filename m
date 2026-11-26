From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/hister: rename to nixos/nogon
Date: Thu, 26 Nov 2026 13:22:52 +0000
Message-ID: <593627.patch.e00841629aeb@nixpkgs.nixlore.dev>
In-Reply-To: <593627@nixpkgs.nixlore.dev>
References: <593627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593627/commits/e00841629aebdf9e0b54c9d8f8245dfc3c2cb642
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/modules/module-list.nix              |   2 +-
 nixos/modules/services/web-apps/hister.nix | 224 --------------------
 nixos/modules/services/web-apps/nogon.nix  | 234 +++++++++++++++++++++
 3 files changed, 235 insertions(+), 225 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/hister.nix
 create mode 100644 nixos/modules/services/web-apps/nogon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..3ab8b8a6b60f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1770,7 +1770,6 @@
   ./services/web-apps/haven.nix
   ./services/web-apps/healthchecks.nix
   ./services/web-apps/hedgedoc.nix
-  ./services/web-apps/hister.nix
   ./services/web-apps/hledger-web.nix
   ./services/web-apps/homebox.nix
   ./services/web-apps/homer.nix
@@ -1832,6 +1831,7 @@
   ./services/web-apps/nifi.nix
   ./services/web-apps/nipap.nix
   ./services/web-apps/node-red.nix
+  ./services/web-apps/nogon.nix
   ./services/web-apps/nostr-rs-relay.nix
   ./services/web-apps/ocis.nix
   ./services/web-apps/olivetin.nix
diff --git a/nixos/modules/services/web-apps/hister.nix b/nixos/modules/services/web-apps/hister.nix
deleted file mode 100644
index 8b0ecab66a94..000000000000
--- a/nixos/modules/services/web-apps/hister.nix
+++ /dev/null
@@ -1,224 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.services.hister;
-
-  yamlFormat = pkgs.formats.yaml { };
-
-  dataDir = if cfg.dataDir != null then cfg.dataDir else "/var/lib/hister";
-  generatedConfig = yamlFormat.generate "hister-config.yml" cfg.settings;
-  hasConfig = cfg.configPath != null || cfg.settings != { };
-  runtimeConfigSource = if cfg.settings != { } then generatedConfig else cfg.configPath;
-  runtimeConfig = "/run/hister/config.yml";
-
-  histerEnv =
-    lib.optionalAttrs (cfg.port != null) {
-      HISTER_PORT = toString cfg.port;
-    }
-    // lib.optionalAttrs hasConfig {
-      HISTER_CONFIG = runtimeConfig;
-    }
-    // {
-      HISTER_DATA_DIR = dataDir;
-    };
-
-  privilegedPort = cfg.port != null && cfg.port < 1024;
-in
-{
-  meta.maintainers = with lib.maintainers; [ _4evy ];
-
-  options.services.hister = {
-    enable = lib.mkEnableOption "Hister, a web history service with content-based search";
-
-    package = lib.mkPackageOption pkgs "hister" { };
-
-    user = lib.mkOption {
-      type = lib.types.str;
-      default = "hister";
-      description = "User account under which Hister runs.";
-    };
-
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = "hister";
-      description = "Group under which Hister runs.";
-    };
-
-    dataDir = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      example = "/var/lib/hister";
-      description = ''
-        Directory where Hister stores its data. When `null` (the default), the
-        service is isolated under `/var/lib/hister` via systemd's
-        `StateDirectory=`. When set to an explicit path, that path is created
-        with `systemd-tmpfiles` and granted via `ReadWritePaths=` instead.
-      '';
-    };
-
-    port = lib.mkOption {
-      type = lib.types.nullOr lib.types.port;
-      default = null;
-      example = 4433;
-      description = ''
-        Port on which Hister listens. When set, this overrides the port in
-        `server.address` from the configuration file via the `HISTER_PORT`
-        environment variable.
-      '';
-    };
-
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Whether to open {option}`services.hister.port` in the firewall. Has no
-        effect if `port` is `null`.
-      '';
-    };
-
-    configPath = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      example = "/etc/hister/config.yml";
-      description = ''
-        Path to an existing Hister configuration file mounted read-only into
-        the service runtime directory and passed via `HISTER_CONFIG`. Mutually
-        exclusive with {option}`services.hister.settings`.
-      '';
-    };
-
-    environmentFile = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
-      default = null;
-      example = "/run/secrets/hister.env";
-      description = ''
-        Path to an environment file (read at service start) used to inject
-        secrets such as `HISTER__APP__ACCESS_TOKEN` without placing them in the
-        world-readable Nix store.
-      '';
-    };
-
-    settings = lib.mkOption {
-      type = yamlFormat.type;
-      default = { };
-      description = ''
-        Hister configuration rendered to YAML and passed via `HISTER_CONFIG`.
-        Accepts any structure the server accepts: see the `app`, `server`,
-        `indexer`, `crawler`, `hotkeys`, `extractors`, `semantic_search`, and
-        `sensitive_content_patterns` blocks documented upstream.
-      '';
-      example = lib.literalExpression ''
-        {
-          app = {
-            search_url = "https://google.com/search?q={query}";
-            log_level = "info";
-          };
-          server = {
-            address = "127.0.0.1:4433";
-            database = "db.sqlite3";
-          };
-          hotkeys.web = {
-            "/" = "focus_search_input";
-            "enter" = "open_result";
-          };
-        }
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = !(cfg.configPath != null && cfg.settings != { });
-        message = "Only one of services.hister.configPath and services.hister.settings can be set";
-      }
-    ];
-
-    environment.systemPackages = [ cfg.package ];
-
-    users.users = lib.mkIf (cfg.user == "hister") {
-      hister = {
-        description = "Hister web history service";
-        group = cfg.group;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == "hister") {
-      hister = { };
-    };
-
-    systemd.tmpfiles.settings."10-hister"."${dataDir}".d = lib.mkIf (cfg.dataDir != null) {
-      user = cfg.user;
-      group = cfg.group;
-      mode = "0750";
-    };
-
-    systemd.services.hister = {
-      description = "Hister web history service";
-      after = [
-        "network.target"
-        "systemd-tmpfiles-setup.service"
-        "systemd-tmpfiles-resetup.service"
-      ];
-      wantedBy = [ "multi-user.target" ];
-
-      environment = histerEnv;
-
-      serviceConfig = {
-        ExecStart = "${lib.getExe cfg.package} listen";
-        Restart = "on-failure";
-        User = cfg.user;
-        Group = cfg.group;
-        RuntimeDirectory = lib.mkIf hasConfig "hister";
-        RuntimeDirectoryMode = lib.mkIf hasConfig "0750";
-        BindReadOnlyPaths = lib.mkIf hasConfig [ "${runtimeConfigSource}:${runtimeConfig}" ];
-        StateDirectory = lib.mkIf (cfg.dataDir == null) "hister";
-        StateDirectoryMode = lib.mkIf (cfg.dataDir == null) "0750";
-        ReadWritePaths = lib.mkIf (cfg.dataDir != null) [ cfg.dataDir ];
-        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-
-        AmbientCapabilities = lib.mkIf privilegedPort [ "CAP_NET_BIND_SERVICE" ];
-        CapabilityBoundingSet = if privilegedPort then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
-
-        NoNewPrivileges = true;
-        ProtectSystem = "strict";
-        ProtectHome = true;
-        PrivateTmp = true;
-        PrivateDevices = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectKernelLogs = true;
-        ProtectControlGroups = true;
-        ProtectClock = true;
-        ProtectHostname = true;
-        ProtectProc = "invisible";
-        ProcSubset = "pid";
-        LockPersonality = true;
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-        ];
-        MemoryDenyWriteExecute = true;
-        UMask = "0077";
-      };
-    };
-
-    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall && cfg.port != null) [ cfg.port ];
-  };
-}
diff --git a/nixos/modules/services/web-apps/nogon.nix b/nixos/modules/services/web-apps/nogon.nix
new file mode 100644
index 000000000000..12a333afd478
--- /dev/null
+++ b/nixos/modules/services/web-apps/nogon.nix
@@ -0,0 +1,234 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.nogon;
+
+  useLegacyDefault = lib.versionOlder config.system.stateVersion "27.11";
+  defaultName = if useLegacyDefault then "hister" else "nogon";
+
+  yamlFormat = pkgs.formats.yaml { };
+
+  dataDir = if cfg.dataDir != null then cfg.dataDir else "/var/lib/${defaultName}";
+  generatedConfig = yamlFormat.generate "nogon-config.yml" cfg.settings;
+  hasConfig = cfg.configPath != null || cfg.settings != { };
+  runtimeConfigSource = if cfg.settings != { } then generatedConfig else cfg.configPath;
+  runtimeConfig = "/run/nogon/config.yml";
+
+  nogonEnv =
+    lib.optionalAttrs (cfg.port != null) {
+      NOGON_PORT = toString cfg.port;
+    }
+    // lib.optionalAttrs hasConfig {
+      NOGON_CONFIG = runtimeConfig;
+    }
+    // {
+      NOGON_DATA_DIR = dataDir;
+    };
+
+  privilegedPort = cfg.port != null && cfg.port < 1024;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "hister" ] [ "services" "nogon" ])
+  ];
+
+  meta.maintainers = with lib.maintainers; [ _4evy ];
+
+  options.services.nogon = {
+    enable = lib.mkEnableOption "Nogon, a web history service with content-based search";
+
+    package = lib.mkPackageOption pkgs "nogon" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultName;
+      defaultText = lib.literalMD ''`"hister"` if `config.system.stateVersion` < "27.11", otherwise `"nogon"`'';
+      description = "User account under which Nogon runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = defaultName;
+      defaultText = lib.literalMD ''`"hister"` if `config.system.stateVersion` < "27.11", otherwise `"nogon"`'';
+      description = "Group under which Nogon runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/var/lib/nogon";
+      description = ''
+        Directory where Nogon stores its data. When `null` (the default), the
+        service is isolated under `/var/lib/nogon` (or `/var/lib/hister` if `stateVersion` < "27.11")
+        via systemd's `StateDirectory=`. When set to an explicit path, that path is created
+        with `systemd-tmpfiles` and granted via `ReadWritePaths=` instead.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.nullOr lib.types.port;
+      default = null;
+      example = 4433;
+      description = ''
+        Port on which Nogon listens. When set, this overrides the port in
+        `server.address` from the configuration file via the `NOGON_PORT`
+        environment variable.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open {option}`services.nogon.port` in the firewall. Has no
+        effect if `port` is `null`.
+      '';
+    };
+
+    configPath = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/etc/nogon/config.yml";
+      description = ''
+        Path to an existing Nogon configuration file mounted read-only into
+        the service runtime directory and passed via `NOGON_CONFIG`. Mutually
+        exclusive with {option}`services.nogon.settings`.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/nogon.env";
+      description = ''
+        Path to an environment file (read at service start) used to inject
+        secrets such as `NOGON__APP__ACCESS_TOKEN` without placing them in the
+        world-readable Nix store.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = yamlFormat.type;
+      default = { };
+      description = ''
+        Nogon configuration rendered to YAML and passed via `NOGON_CONFIG`.
+        Accepts any structure the server accepts: see the `app`, `server`,
+        `indexer`, `crawler`, `hotkeys`, `extractors`, `semantic_search`, and
+        `sensitive_content_patterns` blocks documented upstream.
+      '';
+      example = lib.literalExpression ''
+        {
+          app = {
+            search_url = "https://google.com/search?q={query}";
+            log_level = "info";
+          };
+          server = {
+            address = "127.0.0.1:4433";
+            database = "db.sqlite3";
+          };
+          hotkeys.web = {
+            "/" = "focus_search_input";
+            "enter" = "open_result";
+          };
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.configPath != null && cfg.settings != { });
+        message = "Only one of services.nogon.configPath and services.nogon.settings can be set";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    users.users = lib.mkIf (cfg.user == defaultName) {
+      ${cfg.user} = {
+        description = "Nogon web history service";
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == defaultName) {
+      ${cfg.group} = { };
+    };
+
+    systemd.tmpfiles.settings."10-nogon"."${dataDir}".d = lib.mkIf (cfg.dataDir != null) {
+      user = cfg.user;
+      group = cfg.group;
+      mode = "0750";
+    };
+
+    systemd.services.nogon = {
+      description = "Nogon web history service";
+      aliases = [ "hister.service" ];
+      after = [
+        "network.target"
+        "systemd-tmpfiles-setup.service"
+        "systemd-tmpfiles-resetup.service"
+      ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = nogonEnv;
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} listen";
+        Restart = "on-failure";
+        User = cfg.user;
+        Group = cfg.group;
+        RuntimeDirectory = lib.mkIf hasConfig "nogon";
+        RuntimeDirectoryMode = lib.mkIf hasConfig "0750";
+        BindReadOnlyPaths = lib.mkIf hasConfig [ "${runtimeConfigSource}:${runtimeConfig}" ];
+        StateDirectory = lib.mkIf (cfg.dataDir == null) defaultName;
+        StateDirectoryMode = lib.mkIf (cfg.dataDir == null) "0750";
+        ReadWritePaths = lib.mkIf (cfg.dataDir != null) [ cfg.dataDir ];
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+        AmbientCapabilities = lib.mkIf privilegedPort [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = if privilegedPort then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        LockPersonality = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        MemoryDenyWriteExecute = true;
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall && cfg.port != null) [ cfg.port ];
+  };
+}
