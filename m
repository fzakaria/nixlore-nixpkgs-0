From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sstorytime: init module
Date: Mon, 03 Aug 2026 14:30:33 +0000
Message-ID: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
In-Reply-To: <548837@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837/commits/18f6da582b5f786fc0bf6a1038543a1f4e03f70a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSTconfig via environment.etc glob, RFC42-style settings, local
PostgreSQL over the Unix socket with peer auth, http_server on
configurable -http/-https, and sstorytime-run as a systemd-run oneshot
sharing the server unit identity and environment.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/sstorytime.nix  | 284 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/sstorytime.nix                    |  53 ++++
 5 files changed, 341 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/sstorytime.nix
 create mode 100644 nixos/tests/sstorytime.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e84c3bfbbd63..23f817f30b22 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -54,6 +54,8 @@
 
 - [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
 
+- [SSTorytime](https://github.com/markburgess/SSTorytime), graph knowledge base on PostgreSQL with an N4L CLI and a small HTTP UI. Available as [services.sstorytime](#opt-services.sstorytime.enable).
+
 - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
 
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953343df682e..27dc2f820c02 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1826,6 +1826,7 @@
   ./services/web-apps/sogo.nix
   ./services/web-apps/speedtest-tracker.nix
   ./services/web-apps/sshwifty.nix
+  ./services/web-apps/sstorytime.nix
   ./services/web-apps/stash.nix
   ./services/web-apps/stirling-pdf.nix
   ./services/web-apps/strfry.nix
diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
new file mode 100644
index 000000000000..0a9184afa13e
--- /dev/null
+++ b/nixos/modules/services/web-apps/sstorytime.nix
@@ -0,0 +1,284 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    mkIf
+    mkDefault
+    mkMerge
+    types
+    ;
+
+  cfg = config.services.sstorytime;
+  dbName = "sstoryline";
+  configPath = "/etc/sstorytime";
+  stateDir = "/var/lib/sstorytime";
+
+  defaultDatabaseUri = "postgresql://${dbName}@/${dbName}?host=/run/postgresql";
+
+  commonServiceConfig = {
+    User = dbName;
+    Group = dbName;
+    StateDirectory = "sstorytime";
+    WorkingDirectory = "%S/sstorytime";
+    EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+  };
+
+  # linkding-manage / lasuite-*-manage: same user/state/env as the long-running unit.
+  systemdRunArgs = lib.escapeShellArgs (
+    [
+      "--quiet"
+      "--collect"
+      "--pipe"
+      "--wait"
+      "--service-type=exec"
+      "--uid=${commonServiceConfig.User}"
+      "--gid=${commonServiceConfig.Group}"
+      "--working-directory=${stateDir}"
+      "--property=StateDirectory=${commonServiceConfig.StateDirectory}"
+    ]
+    ++ lib.optional (cfg.environmentFile != null) "--property=EnvironmentFile=${cfg.environmentFile}"
+    ++ lib.mapAttrsToList (name: value: "--setenv=${name}=${value}") (
+      cfg.settings
+      // {
+        PATH = lib.makeBinPath [ cfg.package ];
+      }
+    )
+    ++ [ "--" ]
+  );
+
+  sstorytime-run = pkgs.writeShellApplication {
+    name = "sstorytime-run";
+    text = ''
+      exec ${lib.getExe' config.systemd.package "systemd-run"} \
+        ${systemdRunArgs} \
+        "$@"
+    '';
+  };
+in
+{
+  meta.maintainers = lib.teams.ngi.members;
+
+  options.services.sstorytime = {
+    enable = mkEnableOption "SSTorytime, a unified graph process for mapping knowledge";
+
+    package = mkPackageOption pkgs "sstorytime" { };
+
+    openFirewall = mkEnableOption "opening the SSTorytime ports in the firewall";
+
+    httpPort = mkOption {
+      type = types.port;
+      default = 8080;
+      description = "HTTP listen port (redirects to HTTPS).";
+    };
+
+    httpsPort = mkOption {
+      type = types.port;
+      default = 8443;
+      description = "HTTPS listen port for the web UI and API.";
+    };
+
+    configDir = mkOption {
+      type = types.path;
+      default = "${cfg.package}/share/SSTconfig";
+      defaultText = lib.literalExpression ''"''${config.services.sstorytime.package}/share/SSTconfig"'';
+      description = ''
+        Directory that contains configuration files to be installed under
+        {file}`${configPath}`.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (types.nullOr types.str);
+        options = {
+          POSTGRESQL_URI = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "postgresql://sstoryline@/sstoryline?host=/run/postgresql";
+            description = ''
+              PostgreSQL connection URI. When
+              {option}`database.createLocally` is true, defaults to a peer-auth
+              socket URI. For remote databases prefer
+              {option}`environmentFile` if the URI contains secrets.
+            '';
+          };
+
+          SST_CONFIG_PATH = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = configPath;
+            description = ''
+              Directory of SSTconfig ontology files (arrows, closures, …).
+              Defaults to {file}`${configPath}` when the service is enabled.
+            '';
+          };
+        };
+      };
+      default = { };
+      apply = lib.filterAttrs (_: v: v != null);
+      example = {
+        POSTGRESQL_URI = "postgresql://sstoryline@/sstoryline?host=/run/postgresql";
+      };
+      description = ''
+        Environment for the service and {command}`sstorytime-run`.
+        Null values are omitted. Extra freeform keys are passed through as
+        additional environment variables.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/sstorytime.env";
+      description = ''
+        Optional EnvironmentFile (e.g. secrets for `POSTGRESQL_URI` via sops).
+        Used by the service and by {command}`sstorytime-run`.
+      '';
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Local PostgreSQL role/database `sstoryline` and default
+          {option}`settings.POSTGRESQL_URI` using the Unix socket at
+          {file}`/run/postgresql` (peer auth as user `sstoryline`).
+        '';
+      };
+    };
+
+    finalPackage = mkOption {
+      type = types.package;
+      visible = false;
+      readOnly = true;
+      default = sstorytime-run;
+      defaultText = lib.literalExpression "sstorytime-run (systemd-run wrapper)";
+      description = ''
+        Runs tools in a transient unit with the same user, state directory,
+        and environment as {option}`systemd.services.sstorytime`.
+        Example: {command}`sstorytime-run N4L -u notes.n4l`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          cfg.database.createLocally || cfg.settings ? POSTGRESQL_URI || cfg.environmentFile != null;
+        message = ''
+          services.sstorytime: when database.createLocally is false, set
+          settings.POSTGRESQL_URI or environmentFile (e.g. sops) so the service
+          can reach PostgreSQL.
+        '';
+      }
+    ];
+
+    # `/*` makes etc a directory of links so nested entries can extend it.
+    environment.etc.sstorytime.source = "${cfg.configDir}/*";
+
+    environment.systemPackages = [
+      cfg.package
+      cfg.finalPackage
+    ];
+
+    users.users.${dbName} = {
+      isSystemUser = true;
+      group = dbName;
+      description = "SSTorytime service and database user";
+    };
+    users.groups.${dbName} = { };
+
+    services.sstorytime.settings = mkMerge [
+      {
+        SST_CONFIG_PATH = mkDefault configPath;
+      }
+      (mkIf cfg.database.createLocally {
+        POSTGRESQL_URI = mkDefault defaultDatabaseUri;
+      })
+    ];
+
+    systemd.services.sstorytime = {
+      description = "SSTorytime Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
+      path = [ pkgs.openssl ];
+      environment = cfg.settings;
+      unitConfig = {
+        StartLimitBurst = 5;
+        StartLimitIntervalSec = 100;
+      };
+      preStart = ''
+        mkdir -p cacheroot
+        if [ ! -f cert.pem ] || [ ! -f key.pem ]; then
+          openssl req -x509 -newkey rsa:4096 \
+            -keyout key.pem -out cert.pem \
+            -days 365 -nodes \
+            -subj "/CN=localhost"
+        fi
+      '';
+      serviceConfig = commonServiceConfig // {
+        Restart = "on-failure";
+        RestartSec = 5;
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe' cfg.package "http_server")
+          "-http"
+          ":${toString cfg.httpPort}"
+          "-https"
+          ":${toString cfg.httpsPort}"
+          "-cert"
+          "cert.pem"
+          "-key"
+          "key.pem"
+        ];
+
+        # MemoryDenyWriteExecute breaks Go.
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [
+      cfg.httpPort
+      cfg.httpsPort
+    ];
+
+    services.postgresql = mkIf cfg.database.createLocally {
+      enable = true;
+      ensureUsers = [
+        {
+          name = dbName;
+          ensureDBOwnership = true;
+        }
+      ];
+      ensureDatabases = [ dbName ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 32ac9eda7d70..76d9959ad7ca 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1605,6 +1605,7 @@ in
   sslh = handleTest ./sslh.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
   sssd-legacy-config = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-legacy-config.nix { };
+  sstorytime = runTest ./sstorytime.nix;
   stalwart = runTest ./stalwart/stalwart.nix;
   stardust-xr-atmosphere = runTest ./stardust-xr/atmosphere.nix;
   stardust-xr-flatland = runTest ./stardust-xr/flatland.nix;
diff --git a/nixos/tests/sstorytime.nix b/nixos/tests/sstorytime.nix
new file mode 100644
index 000000000000..7afd6d5bb807
--- /dev/null
+++ b/nixos/tests/sstorytime.nix
@@ -0,0 +1,53 @@
+{ lib, ... }:
+{
+  name = "sstorytime";
+
+  meta = {
+    maintainers = lib.teams.ngi.members;
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.sstorytime = {
+        enable = true;
+        httpPort = 18080;
+        httpsPort = 18443;
+        database.createLocally = true;
+      };
+
+      environment.etc."sstorytime/test".source = pkgs.writeText "sstorytime-test" "extra-config-ok\n";
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.machine.services.sstorytime) package httpPort httpsPort;
+    in
+    ''
+      start_all()
+
+      machine.wait_for_unit("sstorytime.service")
+      machine.wait_for_open_port(${toString httpPort})
+      machine.wait_for_open_port(${toString httpsPort})
+
+      machine.succeed("test -d /etc/sstorytime")
+      machine.succeed("test -f /etc/sstorytime/arrows-LT-1.sst")
+      machine.succeed("test -f /etc/sstorytime/closures.sst")
+      machine.succeed("test -f /etc/sstorytime/test")
+      machine.succeed("grep -q extra-config-ok /etc/sstorytime/test")
+
+      machine.succeed("ln -s ${package.examples}/share/examples /tmp/examples")
+
+      machine.succeed("sstorytime-run N4L -v -u /tmp/examples/SSTorytime.n4l")
+
+      output = machine.succeed("sstorytime-run searchN4L -v SSTorytime")
+      assert "notes about SSTorytime in N4L" in output, "Failed to search for term in graph."
+
+      output = machine.succeed('sstorytime-run N4L -s -adj="pe" /tmp/examples/chinese.n4l')
+      assert "Incidence summary of raw declarations" in output, "Failed to get relation sub-graph."
+
+      output = machine.succeed('sstorytime-run N4L -s -adj="" /tmp/examples/Mary.n4l')
+      assert "Incidence summary of raw declarations" in output, "Failed to summarize graph."
+    '';
+}
