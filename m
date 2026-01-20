From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] docs/release-notes: remove links to renamed services.stalwart-mail option
Date: Tue, 20 Jan 2026 00:43:24 +0000
Message-ID: <481815.patch.aeb0bffd3808@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815/commits/aeb0bffd3808e8e22777fda8cfba1293a1bbc5e7
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* revert changes to previous version minus links to older option
* address review comments:
 https://github.com/NixOS/nixpkgs/pull/481815#pullrequestreview-3680300529
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2706711813
 https://github.com/NixOS/nixpkgs/pull/481815#discussion_r2710242153
---
 .../manual/release-notes/rl-2311.section.md   |   3 +-
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 .../manual/release-notes/rl-2411.section.md   |   3 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/mail/stalwart-mail.nix | 259 -----------------
 nixos/modules/services/mail/stalwart.nix      | 264 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/stalwart/stalwart-config.nix      |  81 ++++++
 nixos/tests/stalwart/stalwart-mail-config.nix |  81 ------
 nixos/tests/stalwart/stalwart-mail.nix        |  86 ------
 nixos/tests/stalwart/stalwart.nix             |  86 ++++++
 pkgs/by-name/st/stalwart-cli/package.nix      |   6 +-
 pkgs/by-name/st/stalwart-mail/package.nix     | 216 --------------
 pkgs/by-name/st/stalwart-mail/spam-filter.nix |  43 ---
 pkgs/by-name/st/stalwart-mail/webadmin.nix    |  77 -----
 pkgs/by-name/st/stalwart/package.nix          | 216 ++++++++++++++
 pkgs/by-name/st/stalwart/spam-filter.nix      |  43 +++
 pkgs/by-name/st/stalwart/webadmin.nix         |  77 +++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   6 +-
 20 files changed, 779 insertions(+), 775 deletions(-)
 delete mode 100644 nixos/modules/services/mail/stalwart-mail.nix
 create mode 100644 nixos/modules/services/mail/stalwart.nix
 create mode 100644 nixos/tests/stalwart/stalwart-config.nix
 delete mode 100644 nixos/tests/stalwart/stalwart-mail-config.nix
 delete mode 100644 nixos/tests/stalwart/stalwart-mail.nix
 create mode 100644 nixos/tests/stalwart/stalwart.nix
 delete mode 100644 pkgs/by-name/st/stalwart-mail/package.nix
 delete mode 100644 pkgs/by-name/st/stalwart-mail/spam-filter.nix
 delete mode 100644 pkgs/by-name/st/stalwart-mail/webadmin.nix
 create mode 100644 pkgs/by-name/st/stalwart/package.nix
 create mode 100644 pkgs/by-name/st/stalwart/spam-filter.nix
 create mode 100644 pkgs/by-name/st/stalwart/webadmin.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index d7fe84cbf70e..3083141e77f6 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -983,8 +983,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
   [services.sitespeed-io](#opt-services.sitespeed-io.enable).
 
 - [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP,
-  JMAP). Available as
-  [services.stalwart-mail](#opt-services.stalwart-mail.enable).
+  JMAP). Available as `services.stalwart-mail`.
 
 
 - [tang](https://github.com/latchset/tang), a server for binding data to
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 7f2e0f622c62..9f0bab8129af 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -741,7 +741,7 @@ Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` for Pi
 
 - `services.soju` now has a wrapper for the `sojuctl` command, pointed at the service config file. It also has the new option `adminSocket.enable`, which creates a unix admin socket at `/run/soju/admin`.
 
-- `services.stalwart-mail` uses the legacy version 0.6.X as default because newer `stalwart-mail` versions require a [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md). Change [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package) to `pkgs.stalwart-mail` if you wish to switch to the new version.
+- `services.stalwart-mail` uses the legacy version 0.6.X as default because newer `stalwart-mail` versions require a [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md). Change `services.stalwart-mail.package` to `pkgs.stalwart-mail` if you wish to switch to the new version.
 
 - `services.teeworlds` module now has a wealth of configuration options, including a new `package` option.
 
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 28cc21b77b4d..10392e1dea75 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -508,8 +508,7 @@
 
 - Legacy package `stalwart-mail_0_6` was dropped, please note the
   [manual upgrade process](https://github.com/stalwartlabs/mail-server/blob/main/UPGRADING.md)
-  before changing the package to `pkgs.stalwart-mail` in
-  [`services.stalwart-mail.package`](#opt-services.stalwart-mail.package).
+  before changing the package to `pkgs.stalwart-mail` in `services.stalwart-mail.package`.
 
 - `nomad_1_5` and `nomad_1_6` were dropped, as [they have reached end-of-life upstream](https://support.hashicorp.com/hc/en-us/articles/360021185113-Support-Period-and-End-of-Life-EOL-Policy). Evaluating them will throw an error.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a6913729e510..b6c19e8cc5de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -778,7 +778,7 @@
   ./services/mail/rss2email.nix
   ./services/mail/schleuder.nix
   ./services/mail/spamassassin.nix
-  ./services/mail/stalwart-mail.nix
+  ./services/mail/stalwart.nix
   ./services/mail/sympa.nix
   ./services/mail/tlsrpt.nix
   ./services/mail/zeyple.nix
diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
deleted file mode 100644
index a0ea04e50a14..000000000000
--- a/nixos/modules/services/mail/stalwart-mail.nix
+++ /dev/null
@@ -1,259 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.stalwart-mail;
-  configFormat = pkgs.formats.toml { };
-  configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;
-  useLegacyStorage = lib.versionOlder config.system.stateVersion "24.11";
-
-  parsePorts =
-    listeners:
-    let
-      parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
-      splitAddress = addr: lib.splitString ":" addr;
-      extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
-    in
-    map (address: extractPort address) (parseAddresses listeners);
-
-in
-{
-  options.services.stalwart-mail = {
-    enable = lib.mkEnableOption "the Stalwart all-in-one email server";
-
-    package = lib.mkPackageOption pkgs "stalwart-mail" { };
-
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Whether to open TCP firewall ports, which are specified in
-        {option}`services.stalwart-mail.settings.server.listener` on all interfaces.
-      '';
-    };
-
-    settings = lib.mkOption {
-      inherit (configFormat) type;
-      default = { };
-      description = ''
-        Configuration options for the Stalwart email server.
-        See <https://stalw.art/docs/category/configuration> for available options.
-
-        By default, the module is configured to store everything locally.
-      '';
-    };
-
-    dataDir = lib.mkOption {
-      type = lib.types.path;
-      default = "/var/lib/stalwart-mail";
-      description = ''
-        Data directory for stalwart
-      '';
-    };
-
-    credentials = lib.mkOption {
-      description = ''
-        Credentials envs used to configure Stalwart-Mail secrets.
-        These secrets can be accessed in configuration values with
-        the macros such as
-        `%{file:/run/credentials/stalwart-mail.service/VAR_NAME}%`.
-      '';
-      type = lib.types.attrsOf lib.types.str;
-      default = { };
-      example = {
-        user_admin_password = "/run/keys/stalwart_admin_password";
-      };
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          !(
-            (lib.hasAttrByPath [ "settings" "queue" ] cfg)
-            && (builtins.any (lib.hasAttrByPath [
-              "value"
-              "next-hop"
-            ]) (lib.attrsToList cfg.settings.queue))
-          );
-        message = ''
-          Stalwart deprecated `next-hop` in favor of "virtual queues" `queue.strategy.route` \
-          with v0.13.0 see [Outbound Strategy](https://stalw.art/docs/mta/outbound/strategy/#configuration) \
-          and [release announcement](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
-        '';
-      }
-    ];
-
-    # Default config: all local
-    services.stalwart-mail.settings = {
-      tracer.stdout = {
-        type = lib.mkDefault "stdout";
-        level = lib.mkDefault "info";
-        ansi = lib.mkDefault false; # no colour markers to journald
-        enable = lib.mkDefault true;
-      };
-      store =
-        if useLegacyStorage then
-          {
-            # structured data in SQLite, blobs on filesystem
-            db.type = lib.mkDefault "sqlite";
-            db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
-            fs.type = lib.mkDefault "fs";
-            fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
-          }
-        else
-          {
-            # everything in RocksDB
-            db.type = lib.mkDefault "rocksdb";
-            db.path = lib.mkDefault "${cfg.dataDir}/db";
-            db.compression = lib.mkDefault "lz4";
-          };
-      storage.data = lib.mkDefault "db";
-      storage.fts = lib.mkDefault "db";
-      storage.lookup = lib.mkDefault "db";
-      storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
-      directory.internal.type = lib.mkDefault "internal";
-      directory.internal.store = lib.mkDefault "db";
-      storage.directory = lib.mkDefault "internal";
-      resolver.type = lib.mkDefault "system";
-      resolver.public-suffix = lib.mkDefault [
-        "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
-      ];
-      spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
-      webadmin =
-        let
-          hasHttpListener = builtins.any (listener: listener.protocol == "http") (
-            lib.attrValues (cfg.settings.server.listener or { })
-          );
-        in
-        {
-          path = "/var/cache/stalwart-mail";
-          resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
-        };
-    };
-
-    # This service stores a potentially large amount of data.
-    # Running it as a dynamic user would force chown to be run everytime the
-    # service is restarted on a potentially large number of files.
-    # That would cause unnecessary and unwanted delays.
-    users = {
-      groups.stalwart-mail = { };
-      users.stalwart-mail = {
-        isSystemUser = true;
-        group = "stalwart-mail";
-      };
-    };
-
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - stalwart-mail stalwart-mail - -"
-    ];
-
-    systemd = {
-      services.stalwart-mail = {
-        description = "Stalwart Mail Server";
-        wantedBy = [ "multi-user.target" ];
-        after = [
-          "local-fs.target"
-          "network.target"
-        ];
-
-        serviceConfig = {
-          # Upstream service config
-          Type = "simple";
-          LimitNOFILE = 65536;
-          KillMode = "process";
-          KillSignal = "SIGINT";
-          Restart = "on-failure";
-          RestartSec = 5;
-          SyslogIdentifier = "stalwart-mail";
-
-          ExecStartPre =
-            if useLegacyStorage then
-              ''
-                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/data/blobs
-              ''
-            else
-              ''
-                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/db
-              '';
-          ExecStart = [
-            ""
-            "${lib.getExe cfg.package} --config=${configFile}"
-          ];
-          LoadCredential = lib.mapAttrsToList (key: value: "${key}:${value}") cfg.credentials;
-
-          ReadWritePaths = [
-            cfg.dataDir
-          ];
-          CacheDirectory = "stalwart-mail";
-          StateDirectory = "stalwart-mail";
-
-          # Upstream uses "stalwart" as the username since 0.12.0
-          User = "stalwart-mail";
-          Group = "stalwart-mail";
-
-          # Bind standard privileged ports
-          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
-
-          # Hardening
-          DeviceAllow = [ "" ];
-          LockPersonality = true;
-          MemoryDenyWriteExecute = true;
-          PrivateDevices = true;
-          PrivateUsers = false; # incompatible with CAP_NET_BIND_SERVICE
-          ProcSubset = "pid";
-          PrivateTmp = true;
-          ProtectClock = true;
-          ProtectControlGroups = true;
-          ProtectHome = true;
-          ProtectHostname = true;
-          ProtectKernelLogs = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectProc = "invisible";
-          ProtectSystem = "strict";
-          RestrictAddressFamilies = [
-            "AF_INET"
-            "AF_INET6"
-          ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [
-            "@system-service"
-            "~@privileged"
-          ];
-          UMask = "0077";
-        };
-        unitConfig.ConditionPathExists = [
-          "${configFile}"
-        ];
-      };
-    };
-
-    # Make admin commands available in the shell
-    environment.systemPackages = [ cfg.package ];
-
-    networking.firewall =
-      lib.mkIf (cfg.openFirewall && (builtins.hasAttr "listener" cfg.settings.server))
-        {
-          allowedTCPPorts = parsePorts cfg.settings.server.listener;
-        };
-  };
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      happysalada
-      euxane
-      onny
-      norpol
-    ];
-  };
-}
diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
new file mode 100644
index 000000000000..5d1263bd794d
--- /dev/null
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -0,0 +1,264 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.stalwart;
+  configFormat = pkgs.formats.toml { };
+  configFile = configFormat.generate "stalwart.toml" cfg.settings;
+  useLegacyStorage = lib.versionOlder config.system.stateVersion "24.11";
+
+  parsePorts =
+    listeners:
+    let
+      parseAddresses = listeners: lib.flatten (lib.mapAttrsToList (name: value: value.bind) listeners);
+      splitAddress = addr: lib.splitString ":" addr;
+      extractPort = addr: lib.toInt (builtins.foldl' (a: b: b) "" (splitAddress addr));
+    in
+    map (address: extractPort address) (parseAddresses listeners);
+
+in
+{
+  imports = [
+    # since 0.12.0 (2025-05-26) release, upstream re-branded project to 'stalwart' due to inclusion of collaboration features (CalDAV, CardDAV, and WebDAV)
+    #  https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.0
+    (lib.mkRenamedOptionModule [ "services" "stalwart-mail" ] [ "services" "stalwart" ])
+  ];
+  options.services.stalwart = {
+    enable = lib.mkEnableOption "the all-in-one collaboration and mail server, Stalwart";
+
+    package = lib.mkPackageOption pkgs "stalwart" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open TCP firewall ports, which are specified in
+        {option}`services.stalwart.settings.server.listener` on all interfaces.
+      '';
+    };
+
+    settings = lib.mkOption {
+      inherit (configFormat) type;
+      default = { };
+      description = ''
+        Configuration options for the Stalwart collaboration and e-mail server.
+        See <https://stalw.art/docs/category/configuration> for available options.
+
+        By default, the module is configured to store everything locally.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/stalwart";
+      description = ''
+        Data directory for stalwart
+      '';
+    };
+
+    credentials = lib.mkOption {
+      description = ''
+        Credentials envs used to configure Stalwart secrets.
+        These secrets can be accessed in configuration values with
+        the macros such as
+        `%{file:/run/credentials/stalwart.service/VAR_NAME}%`.
+      '';
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        user_admin_password = "/run/keys/stalwart_admin_password";
+      };
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          !(
+            (lib.hasAttrByPath [ "settings" "queue" ] cfg)
+            && (builtins.any (lib.hasAttrByPath [
+              "value"
+              "next-hop"
+            ]) (lib.attrsToList cfg.settings.queue))
+          );
+        message = ''
+          Stalwart deprecated `next-hop` in favor of "virtual queues" `queue.strategy.route` \
+          with v0.13.0 see [Outbound Strategy](https://stalw.art/docs/mta/outbound/strategy/#configuration) \
+          and [release announcement](https://github.com/stalwartlabs/stalwart/blob/main/UPGRADING.md#upgrading-from-v012x-and-v011x-to-v013x).
+        '';
+      }
+    ];
+
+    # Default config: all local
+    services.stalwart.settings = {
+      tracer.stdout = {
+        type = lib.mkDefault "stdout";
+        level = lib.mkDefault "info";
+        ansi = lib.mkDefault false; # no colour markers to journald
+        enable = lib.mkDefault true;
+      };
+      store =
+        if useLegacyStorage then
+          {
+            # structured data in SQLite, blobs on filesystem
+            db.type = lib.mkDefault "sqlite";
+            db.path = lib.mkDefault "${cfg.dataDir}/data/index.sqlite3";
+            fs.type = lib.mkDefault "fs";
+            fs.path = lib.mkDefault "${cfg.dataDir}/data/blobs";
+          }
+        else
+          {
+            # everything in RocksDB
+            db.type = lib.mkDefault "rocksdb";
+            db.path = lib.mkDefault "${cfg.dataDir}/db";
+            db.compression = lib.mkDefault "lz4";
+          };
+      storage.data = lib.mkDefault "db";
+      storage.fts = lib.mkDefault "db";
+      storage.lookup = lib.mkDefault "db";
+      storage.blob = lib.mkDefault (if useLegacyStorage then "fs" else "db");
+      directory.internal.type = lib.mkDefault "internal";
+      directory.internal.store = lib.mkDefault "db";
+      storage.directory = lib.mkDefault "internal";
+      resolver.type = lib.mkDefault "system";
+      resolver.public-suffix = lib.mkDefault [
+        "file://${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+      ];
+      spam-filter.resource = lib.mkDefault "file://${cfg.package.spam-filter}/spam-filter.toml";
+      webadmin =
+        let
+          hasHttpListener = builtins.any (listener: listener.protocol == "http") (
+            lib.attrValues (cfg.settings.server.listener or { })
+          );
+        in
+        {
+          path = "/var/cache/stalwart";
+          resource = lib.mkIf hasHttpListener (lib.mkDefault "file://${cfg.package.webadmin}/webadmin.zip");
+        };
+    };
+
+    # This service stores a potentially large amount of data.
+    # Running it as a dynamic user would force chown to be run everytime the
+    # service is restarted on a potentially large number of files.
+    # That would cause unnecessary and unwanted delays.
+    users = {
+      groups.stalwart = { };
+      users.stalwart = {
+        isSystemUser = true;
+        group = "stalwart";
+      };
+    };
+
+    systemd.tmpfiles.rules = [
+      "d '${cfg.dataDir}' - stalwart stalwart - -"
+    ];
+
+    systemd = {
+      services.stalwart-mail = {
+        description = "Stalwart Server";
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "local-fs.target"
+          "network.target"
+        ];
+
+        serviceConfig = {
+          # Upstream service config
+          Type = "simple";
+          LimitNOFILE = 65536;
+          KillMode = "process";
+          KillSignal = "SIGINT";
+          Restart = "on-failure";
+          RestartSec = 5;
+          SyslogIdentifier = "stalwart";
+
+          ExecStartPre =
+            if useLegacyStorage then
+              ''
+                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/data/blobs
+              ''
+            else
+              ''
+                ${lib.getExe' pkgs.coreutils "mkdir"} -p ${cfg.dataDir}/db
+              '';
+          ExecStart = [
+            ""
+            "${lib.getExe cfg.package} --config=${configFile}"
+          ];
+          LoadCredential = lib.mapAttrsToList (key: value: "${key}:${value}") cfg.credentials;
+
+          ReadWritePaths = [
+            cfg.dataDir
+          ];
+          CacheDirectory = "stalwart";
+          StateDirectory = "stalwart";
+
+          # Upstream uses "stalwart" as the username since 0.12.0
+          User = "stalwart";
+          Group = "stalwart";
+
+          # Bind standard privileged ports
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+
+          # Hardening
+          DeviceAllow = [ "" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          PrivateDevices = true;
+          PrivateUsers = false; # incompatible with CAP_NET_BIND_SERVICE
+          ProcSubset = "pid";
+          PrivateTmp = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+          ];
+          UMask = "0077";
+        };
+        unitConfig.ConditionPathExists = [
+          "${configFile}"
+        ];
+      };
+    };
+
+    # Make admin commands available in the shell
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall =
+      lib.mkIf (cfg.openFirewall && (builtins.hasAttr "listener" cfg.settings.server))
+        {
+          allowedTCPPorts = parsePorts cfg.settings.server.listener;
+        };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      happysalada
+      euxane
+      onny
+      norpol
+    ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 50c27ec6da79..ee3bf21b8211 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1477,7 +1477,7 @@ in
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
   sssd-legacy-config = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-legacy-config.nix { };
-  stalwart-mail = runTest ./stalwart/stalwart-mail.nix;
+  stalwart = runTest ./stalwart/stalwart.nix;
   stargazer = runTest ./web-servers/stargazer.nix;
   starship = runTest ./starship.nix;
   startx = import ./startx.nix { inherit pkgs runTest; };
diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
new file mode 100644
index 000000000000..343f7d9caab8
--- /dev/null
+++ b/nixos/tests/stalwart/stalwart-config.nix
@@ -0,0 +1,81 @@
+{ pkgs, lib, ... }:
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [ certs.ca.cert ];
+
+  services.stalwart = {
+    enable = true;
+    settings = {
+      server.hostname = domain;
+
+      certificate."snakeoil" = {
+        cert = "%{file:${certs.${domain}.cert}}%";
+        private-key = "%{file:${certs.${domain}.key}}%";
+      };
+
+      server.tls = {
+        certificate = "snakeoil";
+        enable = true;
+        implicit = false;
+      };
+
+      server.listener = {
+        "smtp-submission" = {
+          bind = [ "[::]:587" ];
+          protocol = "smtp";
+        };
+
+        "imap" = {
+          bind = [ "[::]:143" ];
+          protocol = "imap";
+        };
+
+        "http" = {
+          bind = [ "[::]:80" ];
+          protocol = "http";
+        };
+      };
+
+      session.auth.mechanisms = "[plain]";
+      session.auth.directory = "'in-memory'";
+      storage.directory = "in-memory";
+
+      storage.data = "rocksdb";
+      storage.fts = "rocksdb";
+      storage.blob = "rocksdb";
+      storage.lookup = "rocksdb";
+
+      session.rcpt.directory = "'in-memory'";
+      queue.strategy.route = "'local'";
+
+      store."rocksdb" = {
+        type = "rocksdb";
+        path = "/var/lib/stalwart-mail/data";
+        compression = "lz4";
+      };
+
+      directory."in-memory" = {
+        type = "memory";
+        principals = [
+          {
+            class = "individual";
+            name = "alice";
+            secret = "foobar";
+            email = [ "alice@${domain}" ];
+          }
+          {
+            class = "individual";
+            name = "bob";
+            secret = "foobar";
+            email = [ "bob@${domain}" ];
+          }
+        ];
+      };
+    };
+  };
+
+}
diff --git a/nixos/tests/stalwart/stalwart-mail-config.nix b/nixos/tests/stalwart/stalwart-mail-config.nix
deleted file mode 100644
index cb2989033763..000000000000
--- a/nixos/tests/stalwart/stalwart-mail-config.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{ pkgs, lib, ... }:
-
-let
-  certs = import ../common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-in
-{
-  security.pki.certificateFiles = [ certs.ca.cert ];
-
-  services.stalwart-mail = {
-    enable = true;
-    settings = {
-      server.hostname = domain;
-
-      certificate."snakeoil" = {
-        cert = "%{file:${certs.${domain}.cert}}%";
-        private-key = "%{file:${certs.${domain}.key}}%";
-      };
-
-      server.tls = {
-        certificate = "snakeoil";
-        enable = true;
-        implicit = false;
-      };
-
-      server.listener = {
-        "smtp-submission" = {
-          bind = [ "[::]:587" ];
-          protocol = "smtp";
-        };
-
-        "imap" = {
-          bind = [ "[::]:143" ];
-          protocol = "imap";
-        };
-
-        "http" = {
-          bind = [ "[::]:80" ];
-          protocol = "http";
-        };
-      };
-
-      session.auth.mechanisms = "[plain]";
-      session.auth.directory = "'in-memory'";
-      storage.directory = "in-memory";
-
-      storage.data = "rocksdb";
-      storage.fts = "rocksdb";
-      storage.blob = "rocksdb";
-      storage.lookup = "rocksdb";
-
-      session.rcpt.directory = "'in-memory'";
-      queue.strategy.route = "'local'";
-
-      store."rocksdb" = {
-        type = "rocksdb";
-        path = "/var/lib/stalwart-mail/data";
-        compression = "lz4";
-      };
-
-      directory."in-memory" = {
-        type = "memory";
-        principals = [
-          {
-            class = "individual";
-            name = "alice";
-            secret = "foobar";
-            email = [ "alice@${domain}" ];
-          }
-          {
-            class = "individual";
-            name = "bob";
-            secret = "foobar";
-            email = [ "bob@${domain}" ];
-          }
-        ];
-      };
-    };
-  };
-
-}
diff --git a/nixos/tests/stalwart/stalwart-mail.nix b/nixos/tests/stalwart/stalwart-mail.nix
deleted file mode 100644
index 6466e648d626..000000000000
--- a/nixos/tests/stalwart/stalwart-mail.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-# Rudimentary test checking that the Stalwart email server can:
-# - receive some message through SMTP submission, then
-# - serve this message through IMAP.
-
-let
-  certs = import ../common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-in
-{ lib, ... }:
-{
-  name = "stalwart-mail";
-
-  nodes.main =
-    { pkgs, ... }:
-    {
-      imports = [
-        ./stalwart-mail-config.nix
-      ];
-
-      environment.systemPackages = [
-        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
-          from smtplib import SMTP
-
-          with SMTP('localhost', 587) as smtp:
-              smtp.starttls()
-              smtp.login('alice', 'foobar')
-              smtp.sendmail(
-                  'alice@${domain}',
-                  'bob@${domain}',
-                  """
-                      From: alice@${domain}
-                      To: bob@${domain}
-                      Subject: Some test message
-
-                      This is a test message.
-                  """.strip()
-              )
-        '')
-
-        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
-          from imaplib import IMAP4
-
-          with IMAP4('localhost') as imap:
-              imap.starttls()
-              status, [caps] = imap.login('bob', 'foobar')
-              assert status == 'OK'
-              imap.select()
-              status, [ref] = imap.search(None, 'ALL')
-              assert status == 'OK'
-              [msgId] = ref.split()
-              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
-              assert status == 'OK'
-              assert msg[0][1].strip() == b'This is a test message.'
-        '')
-      ];
-    };
-
-  testScript = # python
-    ''
-      main.wait_for_unit("stalwart-mail.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-      main.wait_for_open_port(80)
-
-      main.succeed("test-smtp-submission")
-
-      # restart stalwart to test rocksdb compaction of existing database
-      main.succeed("systemctl restart stalwart-mail.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-      main.wait_for_open_port(80)
-
-      main.succeed("test-imap-read")
-
-      main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN")
-      main.succeed("curl --fail http://localhost")
-    '';
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      happysalada
-      euxane
-      onny
-    ];
-  };
-}
diff --git a/nixos/tests/stalwart/stalwart.nix b/nixos/tests/stalwart/stalwart.nix
new file mode 100644
index 000000000000..79d1e3415c20
--- /dev/null
+++ b/nixos/tests/stalwart/stalwart.nix
@@ -0,0 +1,86 @@
+# Rudimentary test checking that the Stalwart collaboration server can:
+# - receive some message through SMTP submission, then
+# - serve this message through IMAP.
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{ lib, ... }:
+{
+  name = "stalwart";
+
+  nodes.main =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./stalwart-config.nix
+      ];
+
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
+          from smtplib import SMTP
+
+          with SMTP('localhost', 587) as smtp:
+              smtp.starttls()
+              smtp.login('alice', 'foobar')
+              smtp.sendmail(
+                  'alice@${domain}',
+                  'bob@${domain}',
+                  """
+                      From: alice@${domain}
+                      To: bob@${domain}
+                      Subject: Some test message
+
+                      This is a test message.
+                  """.strip()
+              )
+        '')
+
+        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+          from imaplib import IMAP4
+
+          with IMAP4('localhost') as imap:
+              imap.starttls()
+              status, [caps] = imap.login('bob', 'foobar')
+              assert status == 'OK'
+              imap.select()
+              status, [ref] = imap.search(None, 'ALL')
+              assert status == 'OK'
+              [msgId] = ref.split()
+              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+              assert status == 'OK'
+              assert msg[0][1].strip() == b'This is a test message.'
+        '')
+      ];
+    };
+
+  testScript = # python
+    ''
+      main.wait_for_unit("stalwart.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
+
+      main.succeed("test-smtp-submission")
+
+      # restart stalwart to test rocksdb compaction of existing database
+      main.succeed("systemctl restart stalwart.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
+
+      main.succeed("test-imap-read")
+
+      main.succeed("test -d /var/cache/stalwart/STALWART_WEBADMIN")
+      main.succeed("curl --fail http://localhost")
+    '';
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      happysalada
+      euxane
+      onny
+    ];
+  };
+}
diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index 4c9d813e7a2f..4c03d8b3b512 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -2,11 +2,11 @@
   lib,
   rustPlatform,
   versionCheckHook,
-  stalwart-mail,
+  stalwart,
 }:
 
 rustPlatform.buildRustPackage {
-  inherit (stalwart-mail) src version cargoDeps;
+  inherit (stalwart) src version cargoDeps;
   pname = "stalwart-cli";
 
   cargoBuildFlags = [
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage {
   dontVersionCheck = true;
 
   meta = {
-    inherit (stalwart-mail.meta) license homepage changelog;
+    inherit (stalwart.meta) license homepage changelog;
     description = "Stalwart Mail Server CLI";
     mainProgram = "stalwart-cli";
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
deleted file mode 100644
index 4be73405bd7e..000000000000
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ /dev/null
@@ -1,216 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  protobuf,
-  bzip2,
-  openssl,
-  sqlite,
-  foundationdb,
-  zstd,
-  stdenv,
-  nix-update-script,
-  nixosTests,
-  rocksdb,
-  callPackage,
-  withFoundationdb ? false,
-  stalwartEnterprise ? false,
-  buildPackages,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "stalwart-mail" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.15.4";
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "stalwart";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-MIy1/8r5CMrTbVTjLFuUneoL3J38kZIgUMweoeaf3L0=";
-  };
-
-  cargoHash = "sha256-jVD11wz9Ab1E9KdNG4kp8Jqm2rJ2aUWuFTAOBga6Fgg=";
-
-  depsBuildBuild = [
-    pkg-config
-    zstd
-  ];
-
-  nativeBuildInputs = [
-    protobuf
-    rustPlatform.bindgenHook
-  ];
-
-  buildInputs = [
-    bzip2
-    openssl
-    sqlite
-    zstd
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
-
-  nativeCheckInputs = [
-    openssl
-  ];
-
-  # Issue: https://github.com/stalwartlabs/stalwart/issues/1104
-  buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "sqlite"
-    "postgres"
-    "mysql"
-    "rocks"
-    "s3"
-    "redis"
-    "azure"
-    "nats"
-  ]
-  ++ lib.optionals withFoundationdb [ "foundationdb" ]
-  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
-
-  env = {
-    OPENSSL_NO_VENDOR = true;
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
-    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
-  }
-  //
-    lib.optionalAttrs
-      (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
-      {
-        JEMALLOC_SYS_WITH_LG_PAGE = 16;
-      };
-
-  postInstall = ''
-    mkdir -p $out/etc/stalwart
-
-    mkdir -p $out/lib/systemd/system
-
-    substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart-mail.service \
-      --replace-fail "__PATH__" "$out"
-  '';
-
-  checkFlags = lib.forEach [
-    # Require running mysql, postgresql daemon
-    "directory::imap::imap_directory"
-    "directory::internal::internal_directory"
-    "directory::ldap::ldap_directory"
-    "directory::sql::sql_directory"
-    "directory::oidc::oidc_directory"
-    "store::blob::blob_tests"
-    "store::lookup::lookup_tests"
-    "smtp::lookup::sql::lookup_sql"
-    # thread 'directory::smtp::lmtp_directory' panicked at tests/src/store/mod.rs:122:44:
-    # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
-    "directory::smtp::lmtp_directory"
-    # thread 'imap::imap_tests' panicked at tests/src/imap/mod.rs:436:14:
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "imap::imap_tests"
-    # thread 'jmap::jmap_tests' panicked at tests/src/jmap/mod.rs:303:14:
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "jmap::jmap_tests"
-    # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "smtp::inbound::data::data"
-    # Expected "X-My-Header: true" but got Received: from foobar.net (unknown [10.0.0.123])
-    "smtp::inbound::scripts::sieve_scripts"
-    # thread 'smtp::outbound::lmtp::lmtp_delivery' panicked at tests/src/smtp/session.rs:313:13:
-    # Expected "<invalid@domain.org> (failed to lookup" but got From: "Mail Delivery Subsystem" <MAILER-DAEMON@localhost>
-    "smtp::outbound::lmtp::lmtp_delivery"
-    # thread 'smtp::outbound::extensions::extensions' panicked at tests/src/smtp/inbound/mod.rs:45:23:
-    # No queue event received.
-    "smtp::outbound::extensions::extensions"
-    # panicked at tests/src/smtp/outbound/smtp.rs:173:5:
-    "smtp::outbound::smtp::smtp_delivery"
-    # panicked at tests/src/smtp/outbound/lmtp.rs
-    "smtp::outbound::lmtp::lmtp_delivery"
-    # thread 'smtp::queue::retry::queue_retry' panicked at tests/src/smtp/queue/retry.rs:119:5:
-    # assertion `left == right` failed
-    #   left: [1, 2, 2]
-    #  right: [1, 2, 3]
-    "smtp::queue::retry::queue_retry"
-    # thread 'smtp::queue::virtualq::virtual_queue' panicked at /build/source/crates/store/src/dispatch/store.rs:548:14:
-    # called `Result::unwrap()` on an `Err` value: Error(Event { inner: Store(MysqlError), keys: [(Reason, String("Input/output error: Input/output error: Connection refused (os error 111)")), (CausedBy, String("crates/store/src/dispatch/store.rs:301"))] })
-    "smtp::queue::virtualq::virtual_queue"
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "store::store_tests"
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "cluster::cluster_tests"
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "webdav::webdav_tests"
-    # thread 'config::parser::tests::toml_parse' panicked at crates/utils/src/config/parser.rs:463:58:
-    # called `Result::unwrap()` on an `Err` value: "Expected ['\\n'] but found '!' in value at line 70."
-    "config::parser::tests::toml_parse"
-    # error[E0432]: unresolved import `r2d2_sqlite`
-    # use of undeclared crate or module `r2d2_sqlite`
-    "backend::sqlite::pool::SqliteConnectionManager::with_init"
-    # thread 'smtp::reporting::analyze::report_analyze' panicked at tests/src/smtp/reporting/analyze.rs:88:5:
-    # assertion `left == right` failed
-    #   left: 0
-    #  right: 12
-    "smtp::reporting::analyze::report_analyze"
-    # thread 'smtp::inbound::dmarc::dmarc' panicked at tests/src/smtp/inbound/mod.rs:59:26:
-    # Expected empty queue but got Reload
-    "smtp::inbound::dmarc::dmarc"
-    # thread 'smtp::queue::concurrent::concurrent_queue' panicked at tests/src/smtp/inbound/mod.rs:65:9:
-    # assertion `left == right` failed
-    "smtp::queue::concurrent::concurrent_queue"
-    # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "smtp::inbound::auth::auth"
-    # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "smtp::inbound::antispam::antispam"
-    # Failed to read system DNS config: io error: No such file or directory (os error 2)
-    "smtp::inbound::vrfy::vrfy_expn"
-    # thread 'smtp::management::queue::manage_queue' panicked at tests/src/smtp/inbound/mod.rs:45:23:
-    # No queue event received.
-    # NOTE: Test unreliable on high load systems
-    "smtp::management::queue::manage_queue"
-    # thread 'responses::tests::parse_responses' panicked at crates/dav-proto/src/responses/mod.rs:671:17:
-    # assertion `left == right` failed: failed for 008.xml
-    #   left: ElementEnd
-    #  right: Bytes([...])
-    "responses::tests::parse_responses"
-    # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
-    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
-    "store::search_tests"
-  ] (test: "--skip=${test}");
-
-  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-
-  # Allow network access during tests on Darwin/macOS
-  __darwinAllowLocalNetworking = true;
-
-  passthru = {
-    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
-    webadmin = buildPackages.callPackage ./webadmin.nix { };
-    spam-filter = callPackage ./spam-filter.nix { };
-    updateScript = nix-update-script { };
-    tests.stalwart-mail = nixosTests.stalwart-mail;
-  };
-
-  meta = {
-    description = "Secure & Modern All-in-One Mail Server (IMAP, JMAP, SMTP)";
-    homepage = "https://github.com/stalwartlabs/mail-server";
-    changelog = "https://github.com/stalwartlabs/mail-server/blob/main/CHANGELOG.md";
-    license = [
-      lib.licenses.agpl3Only
-    ]
-    ++ lib.optionals stalwartEnterprise [
-      {
-        fullName = "Stalwart Enterprise License 1.0 (SELv1) Agreement";
-        url = "https://github.com/stalwartlabs/mail-server/blob/main/LICENSES/LicenseRef-SEL.txt";
-        free = false;
-        redistributable = false;
-      }
-    ];
-
-    mainProgram = "stalwart";
-    maintainers = with lib.maintainers; [
-      happysalada
-      onny
-      oddlama
-      pandapip1
-      norpol
-    ];
-  };
-})
diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
deleted file mode 100644
index 95fc5e43035c..000000000000
--- a/pkgs/by-name/st/stalwart-mail/spam-filter.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  stalwart-mail,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "spam-filter";
-  version = "2.0.5";
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "spam-filter";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2D/0mnkV4G/Gyr48rbMGTo6uTL7pe+AT+DNKqkBTIbA=";
-  };
-
-  buildPhase = ''
-    bash ./build.sh
-  '';
-
-  installPhase = ''
-    mkdir -p $out
-    cp spam-filter.toml $out/
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Secure & modern all-in-one mail server Stalwart (spam-filter module)";
-    homepage = "https://github.com/stalwartlabs/spam-filter";
-    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      mit
-      asl20
-    ];
-    inherit (stalwart-mail.meta) maintainers;
-  };
-})
diff --git a/pkgs/by-name/st/stalwart-mail/webadmin.nix b/pkgs/by-name/st/stalwart-mail/webadmin.nix
deleted file mode 100644
index e77e8ba4c90d..000000000000
--- a/pkgs/by-name/st/stalwart-mail/webadmin.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  stalwart-mail,
-  fetchFromGitHub,
-  trunk,
-  tailwindcss_3,
-  fetchNpmDeps,
-  nix-update-script,
-  nodejs,
-  npmHooks,
-  llvmPackages,
-  wasm-bindgen-cli_0_2_93,
-  binaryen,
-  zip,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "webadmin";
-  version = "0.1.37";
-
-  src = fetchFromGitHub {
-    owner = "stalwartlabs";
-    repo = "webadmin";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-82QvuLkp6j6nJs7jX4NRcnxZ+KNv9RREpM+x8dicfGo=";
-  };
-
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-npm-deps";
-    hash = "sha256-na1HEueX8w7kuDp8LEtJ0nD1Yv39cyk6sEMpS1zix2s=";
-  };
-
-  cargoHash = "sha256-qYIg1BthkpS77I6duYGGX168Y/IO8Mx4SWMQbE0BwDA=";
-
-  postPatch = ''
-    # Using local tailwindcss for compilation
-    substituteInPlace Trunk.toml --replace-fail "npx tailwindcss" "tailwindcss"
-  '';
-
-  nativeBuildInputs = [
-    binaryen
-    llvmPackages.bintools-unwrapped
-    nodejs
-    npmHooks.npmConfigHook
-    tailwindcss_3
-    trunk
-    # needs to match with wasm-bindgen version in upstreams Cargo.lock
-    wasm-bindgen-cli_0_2_93
-
-    zip
-  ];
-
-  NODE_PATH = "$npmDeps";
-
-  buildPhase = ''
-    trunk build --offline --frozen --release
-  '';
-
-  installPhase = ''
-    cd dist
-    mkdir -p $out
-    zip -r $out/webadmin.zip *
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Secure & modern all-in-one mail server Stalwart (webadmin module)";
-    homepage = "https://github.com/stalwartlabs/webadmin";
-    changelog = "https://github.com/stalwartlabs/webadmin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.agpl3Only;
-    inherit (stalwart-mail.meta) maintainers;
-  };
-})
diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
new file mode 100644
index 000000000000..84cbea33885f
--- /dev/null
+++ b/pkgs/by-name/st/stalwart/package.nix
@@ -0,0 +1,216 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  bzip2,
+  openssl,
+  sqlite,
+  foundationdb,
+  zstd,
+  stdenv,
+  nix-update-script,
+  nixosTests,
+  rocksdb,
+  callPackage,
+  withFoundationdb ? false,
+  stalwartEnterprise ? false,
+  buildPackages,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
+  version = "0.15.4";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "stalwart";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MIy1/8r5CMrTbVTjLFuUneoL3J38kZIgUMweoeaf3L0=";
+  };
+
+  cargoHash = "sha256-jVD11wz9Ab1E9KdNG4kp8Jqm2rJ2aUWuFTAOBga6Fgg=";
+
+  depsBuildBuild = [
+    pkg-config
+    zstd
+  ];
+
+  nativeBuildInputs = [
+    protobuf
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    bzip2
+    openssl
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && withFoundationdb) [ foundationdb ];
+
+  nativeCheckInputs = [
+    openssl
+  ];
+
+  # Issue: https://github.com/stalwartlabs/stalwart/issues/1104
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "sqlite"
+    "postgres"
+    "mysql"
+    "rocks"
+    "s3"
+    "redis"
+    "azure"
+    "nats"
+  ]
+  ++ lib.optionals withFoundationdb [ "foundationdb" ]
+  ++ lib.optionals stalwartEnterprise [ "enterprise" ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+  }
+  //
+    lib.optionalAttrs
+      (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isArmv7))
+      {
+        JEMALLOC_SYS_WITH_LG_PAGE = 16;
+      };
+
+  postInstall = ''
+    mkdir -p $out/etc/stalwart
+
+    mkdir -p $out/lib/systemd/system
+
+    substitute resources/systemd/stalwart-mail.service $out/lib/systemd/system/stalwart.service \
+      --replace-fail "__PATH__" "$out"
+  '';
+
+  checkFlags = lib.forEach [
+    # Require running mysql, postgresql daemon
+    "directory::imap::imap_directory"
+    "directory::internal::internal_directory"
+    "directory::ldap::ldap_directory"
+    "directory::sql::sql_directory"
+    "directory::oidc::oidc_directory"
+    "store::blob::blob_tests"
+    "store::lookup::lookup_tests"
+    "smtp::lookup::sql::lookup_sql"
+    # thread 'directory::smtp::lmtp_directory' panicked at tests/src/store/mod.rs:122:44:
+    # called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+    "directory::smtp::lmtp_directory"
+    # thread 'imap::imap_tests' panicked at tests/src/imap/mod.rs:436:14:
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "imap::imap_tests"
+    # thread 'jmap::jmap_tests' panicked at tests/src/jmap/mod.rs:303:14:
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "jmap::jmap_tests"
+    # Failed to read system DNS config: io error: No such file or directory (os error 2)
+    "smtp::inbound::data::data"
+    # Expected "X-My-Header: true" but got Received: from foobar.net (unknown [10.0.0.123])
+    "smtp::inbound::scripts::sieve_scripts"
+    # thread 'smtp::outbound::lmtp::lmtp_delivery' panicked at tests/src/smtp/session.rs:313:13:
+    # Expected "<invalid@domain.org> (failed to lookup" but got From: "Mail Delivery Subsystem" <MAILER-DAEMON@localhost>
+    "smtp::outbound::lmtp::lmtp_delivery"
+    # thread 'smtp::outbound::extensions::extensions' panicked at tests/src/smtp/inbound/mod.rs:45:23:
+    # No queue event received.
+    "smtp::outbound::extensions::extensions"
+    # panicked at tests/src/smtp/outbound/smtp.rs:173:5:
+    "smtp::outbound::smtp::smtp_delivery"
+    # panicked at tests/src/smtp/outbound/lmtp.rs
+    "smtp::outbound::lmtp::lmtp_delivery"
+    # thread 'smtp::queue::retry::queue_retry' panicked at tests/src/smtp/queue/retry.rs:119:5:
+    # assertion `left == right` failed
+    #   left: [1, 2, 2]
+    #  right: [1, 2, 3]
+    "smtp::queue::retry::queue_retry"
+    # thread 'smtp::queue::virtualq::virtual_queue' panicked at /build/source/crates/store/src/dispatch/store.rs:548:14:
+    # called `Result::unwrap()` on an `Err` value: Error(Event { inner: Store(MysqlError), keys: [(Reason, String("Input/output error: Input/output error: Connection refused (os error 111)")), (CausedBy, String("crates/store/src/dispatch/store.rs:301"))] })
+    "smtp::queue::virtualq::virtual_queue"
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "store::store_tests"
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "cluster::cluster_tests"
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "webdav::webdav_tests"
+    # thread 'config::parser::tests::toml_parse' panicked at crates/utils/src/config/parser.rs:463:58:
+    # called `Result::unwrap()` on an `Err` value: "Expected ['\\n'] but found '!' in value at line 70."
+    "config::parser::tests::toml_parse"
+    # error[E0432]: unresolved import `r2d2_sqlite`
+    # use of undeclared crate or module `r2d2_sqlite`
+    "backend::sqlite::pool::SqliteConnectionManager::with_init"
+    # thread 'smtp::reporting::analyze::report_analyze' panicked at tests/src/smtp/reporting/analyze.rs:88:5:
+    # assertion `left == right` failed
+    #   left: 0
+    #  right: 12
+    "smtp::reporting::analyze::report_analyze"
+    # thread 'smtp::inbound::dmarc::dmarc' panicked at tests/src/smtp/inbound/mod.rs:59:26:
+    # Expected empty queue but got Reload
+    "smtp::inbound::dmarc::dmarc"
+    # thread 'smtp::queue::concurrent::concurrent_queue' panicked at tests/src/smtp/inbound/mod.rs:65:9:
+    # assertion `left == right` failed
+    "smtp::queue::concurrent::concurrent_queue"
+    # Failed to read system DNS config: io error: No such file or directory (os error 2)
+    "smtp::inbound::auth::auth"
+    # Failed to read system DNS config: io error: No such file or directory (os error 2)
+    "smtp::inbound::antispam::antispam"
+    # Failed to read system DNS config: io error: No such file or directory (os error 2)
+    "smtp::inbound::vrfy::vrfy_expn"
+    # thread 'smtp::management::queue::manage_queue' panicked at tests/src/smtp/inbound/mod.rs:45:23:
+    # No queue event received.
+    # NOTE: Test unreliable on high load systems
+    "smtp::management::queue::manage_queue"
+    # thread 'responses::tests::parse_responses' panicked at crates/dav-proto/src/responses/mod.rs:671:17:
+    # assertion `left == right` failed: failed for 008.xml
+    #   left: ElementEnd
+    #  right: Bytes([...])
+    "responses::tests::parse_responses"
+    # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
+    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "store::search_tests"
+  ] (test: "--skip=${test}");
+
+  doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+
+  # Allow network access during tests on Darwin/macOS
+  __darwinAllowLocalNetworking = true;
+
+  passthru = {
+    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
+    webadmin = buildPackages.callPackage ./webadmin.nix { };
+    spam-filter = callPackage ./spam-filter.nix { };
+    updateScript = nix-update-script { };
+    tests.stalwart = nixosTests.stalwart;
+  };
+
+  meta = {
+    description = "Secure, modern, and all-in-one mail & collaboration server fluent in IMAP, JMAP, SMTP, CalDAV, CardDAV, and WebDAV";
+    homepage = "https://github.com/stalwartlabs/stalwart";
+    changelog = "https://github.com/stalwartlabs/stalwart/blob/main/CHANGELOG.md";
+    license = [
+      lib.licenses.agpl3Only
+    ]
+    ++ lib.optionals stalwartEnterprise [
+      {
+        fullName = "Stalwart Enterprise License 1.0 (SELv1) Agreement";
+        url = "https://github.com/stalwartlabs/stalwart/blob/main/LICENSES/LicenseRef-SEL.txt";
+        free = false;
+        redistributable = false;
+      }
+    ];
+
+    mainProgram = "stalwart";
+    maintainers = with lib.maintainers; [
+      happysalada
+      onny
+      oddlama
+      pandapip1
+      norpol
+    ];
+  };
+})
diff --git a/pkgs/by-name/st/stalwart/spam-filter.nix b/pkgs/by-name/st/stalwart/spam-filter.nix
new file mode 100644
index 000000000000..68f638a11aa4
--- /dev/null
+++ b/pkgs/by-name/st/stalwart/spam-filter.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  stalwart,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spam-filter";
+  version = "2.0.5";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "spam-filter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2D/0mnkV4G/Gyr48rbMGTo6uTL7pe+AT+DNKqkBTIbA=";
+  };
+
+  buildPhase = ''
+    bash ./build.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp spam-filter.toml $out/
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Secure, modern, and all-in-one mail & collaboration server, Stalwart (spam-filter module)";
+    homepage = "https://github.com/stalwartlabs/spam-filter";
+    changelog = "https://github.com/stalwartlabs/spam-filter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    inherit (stalwart.meta) maintainers;
+  };
+})
diff --git a/pkgs/by-name/st/stalwart/webadmin.nix b/pkgs/by-name/st/stalwart/webadmin.nix
new file mode 100644
index 000000000000..a61847f30acb
--- /dev/null
+++ b/pkgs/by-name/st/stalwart/webadmin.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  rustPlatform,
+  stalwart,
+  fetchFromGitHub,
+  trunk,
+  tailwindcss_3,
+  fetchNpmDeps,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+  llvmPackages,
+  wasm-bindgen-cli_0_2_93,
+  binaryen,
+  zip,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "webadmin";
+  version = "0.1.37";
+
+  src = fetchFromGitHub {
+    owner = "stalwartlabs";
+    repo = "webadmin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-82QvuLkp6j6nJs7jX4NRcnxZ+KNv9RREpM+x8dicfGo=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    hash = "sha256-na1HEueX8w7kuDp8LEtJ0nD1Yv39cyk6sEMpS1zix2s=";
+  };
+
+  cargoHash = "sha256-qYIg1BthkpS77I6duYGGX168Y/IO8Mx4SWMQbE0BwDA=";
+
+  postPatch = ''
+    # Using local tailwindcss for compilation
+    substituteInPlace Trunk.toml --replace-fail "npx tailwindcss" "tailwindcss"
+  '';
+
+  nativeBuildInputs = [
+    binaryen
+    llvmPackages.bintools-unwrapped
+    nodejs
+    npmHooks.npmConfigHook
+    tailwindcss_3
+    trunk
+    # needs to match with wasm-bindgen version in upstreams Cargo.lock
+    wasm-bindgen-cli_0_2_93
+
+    zip
+  ];
+
+  NODE_PATH = "$npmDeps";
+
+  buildPhase = ''
+    trunk build --offline --frozen --release
+  '';
+
+  installPhase = ''
+    cd dist
+    mkdir -p $out
+    zip -r $out/webadmin.zip *
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Secure, modern, and all-in-one mail & collaboration server, Stalwart (webadmin module)";
+    homepage = "https://github.com/stalwartlabs/webadmin";
+    changelog = "https://github.com/stalwartlabs/webadmin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    inherit (stalwart.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d394294c8125..7c9754b8ef01 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1662,6 +1662,7 @@ mapAliases {
   src = throw "The \"src\" package has been renamed to \"simple-revision-control\". If you encounter this error and did not intend to use that package you may have a falsely constructed overlay."; # Added 2025-11-19
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
   stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
+  stalwart-mail = warnAlias "'stalwart-mail' has been renamed to/replaced by 'stalwart'" stalwart; # Added 2026-01-19
   starpls-bin = throw "'starpls-bin' has been renamed to/replaced by 'starpls'"; # Converted to throw 2025-10-27
   station = throw "station has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # Added 2025-06-16
   steam-run-native = throw "'steam-run-native' has been renamed to/replaced by 'steam-run'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d3d396b73cc..1978829a973b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8982,10 +8982,10 @@ with pkgs;
     enableAirplay2 = true;
   };
 
-  stalwart-mail-webadmin = stalwart-mail.webadmin;
-  stalwart-mail-spam-filter = stalwart-mail.spam-filter;
+  stalwart-webadmin = stalwart.webadmin;
+  stalwart-spam-filter = stalwart.spam-filter;
 
-  stalwart-mail-enterprise = stalwart-mail.override {
+  stalwart-enterprise = stalwart.override {
     stalwartEnterprise = true;
   };
 
