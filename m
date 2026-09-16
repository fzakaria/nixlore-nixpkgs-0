From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/hydra: adapt to the Rust queue runner, evaluator and ws server
Date: Wed, 16 Sep 2026 07:14:52 +0000
Message-ID: <563797.patch.17d006d0b884@nixpkgs.nixlore.dev>
In-Reply-To: <563797@nixpkgs.nixlore.dev>
References: <563797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563797/commits/17d006d0b884ca89f61c772e61c4047b6f87b492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The queue runner is a separate daemon now: it takes a TOML config, binds
gRPC and REST sockets, and build machines register themselves through
services.hydra-builder rather than being driven over SSH from
/etc/nix/machines.

The evaluator and the new websocket log server likewise ship as their own
packages and read their own TOML files.

services.hydra.dbi is replaced by services.hydra.dbUrl: Hydra reads
HYDRA_DATABASE_URL now, a libpq URL, and HYDRA_DBI has been gone upstream
for a while, so the old option had stopped having any effect.

services.hydra.buildMachinesFiles is removed along with NIX_REMOTE_SYSTEMS,
which nothing upstream reads any more.

Co-Authored-By: Jörg Thalheim <joerg@thalheim.io>

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01WXgarR6c1r5vvR3FSAUGjP
---
 .../manual/release-notes/rl-2611.section.md   |  11 +
 nixos/modules/module-list.nix                 |   1 +
 .../continuous-integration/hydra/builder.nix  | 305 ++++++++
 .../continuous-integration/hydra/default.nix  | 730 ++++++++++++++++--
 nixos/tests/hydra/common.nix                  |  14 +-
 nixos/tests/hydra/default.nix                 |  14 +-
 6 files changed, 1011 insertions(+), 64 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/hydra/builder.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..293f3bee0829 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -120,6 +120,8 @@
 
 - [rosec](https://github.com/jmylchreest/rosec), a secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers. It can automatically unlock the user's vault on login via PAM. Available as [services.rosec](#opt-services.rosec.enable).
 
+- [Hydra builder](https://github.com/NixOS/hydra), the build agent for Hydra's queue runner. Available as [services.hydra-builder](#opt-services.hydra-builder.enable).
+
 - [NordVPN](https://github.com/NordSecurity/nordvpn-linux), a NordVPN client for linux. Available as [services.nordvpn](options.html#opt-services.nordvpn.enable).
 
 - [RNSD](https://reticulum.network/), the Reticulum Network Stack Daemon. It provides a secure and efficient way to communicate over the Reticulum Network. Available as [services.rnsd](#opt-services.rnsd.enable).
@@ -314,6 +316,15 @@
   make the required changes to your configuration and database, if needed,
   before you upgrade to NixOS 26.11.
 
+- `hydra` has been updated to the Rust queue runner/evaluator:
+  - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
+  - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
+  - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
+
+- NetBox was updated to `>= 4.6.8`. Have a look at the breaking changes
+  of the [4.6 release](https://github.com/netbox-community/netbox/releases/tag/v4.6.0),
+  make the required changes to your database, if needed, then upgrade by setting `services.netbox.package = pkgs.netbox_4_6;` in your configuration.
+
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
 - The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..c9fa0368e5de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -535,6 +535,7 @@
   ./services/continuous-integration/gocd-agent/default.nix
   ./services/continuous-integration/gocd-server/default.nix
   ./services/continuous-integration/hercules-ci-agent/default.nix
+  ./services/continuous-integration/hydra/builder.nix
   ./services/continuous-integration/hydra/default.nix
   ./services/continuous-integration/jenkins/default.nix
   ./services/continuous-integration/jenkins/job-builder.nix
diff --git a/nixos/modules/services/continuous-integration/hydra/builder.nix b/nixos/modules/services/continuous-integration/hydra/builder.nix
new file mode 100644
index 000000000000..43720b5400cc
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/hydra/builder.nix
@@ -0,0 +1,305 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.hydra-builder;
+
+  user = "hydra-builder";
+
+  format = pkgs.formats.toml { };
+in
+{
+  options.services.hydra-builder = {
+    enable = lib.mkEnableOption "the Hydra build agent, which connects to the queue runner over gRPC and executes builds";
+
+    package = lib.mkPackageOption pkgs "hydra-builder" { };
+
+    queueRunnerAddr = lib.mkOption {
+      type = lib.types.singleLineStr;
+      example = "http://hydra.example.org:50051";
+      description = ''
+        Address of the queue runner's gRPC endpoint, see
+        {option}`services.hydra.queueRunner.grpc`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Builder settings, written to {file}`/etc/hydra/builder.toml`.
+      '';
+      default = { };
+      type = lib.types.submodule {
+        options = {
+          pingInterval = lib.mkOption {
+            type = lib.types.ints.positive;
+            default = 10;
+            description = "Interval in seconds at which pings are sent to the queue runner.";
+          };
+
+          speedFactor = lib.mkOption {
+            type = lib.types.oneOf [
+              lib.types.ints.positive
+              lib.types.float
+            ];
+            default = 1;
+            description = "Speed factor of this machine, relative to the other builders.";
+          };
+
+          maxJobs = lib.mkOption {
+            type = lib.types.ints.positive;
+            default = 4;
+            description = ''
+              Maximum number of concurrent jobs. Only honoured when the queue
+              runner's {option}`services.hydra.queueRunner.settings.machineFreeFn`
+              takes job limits into account.
+            '';
+          };
+
+          buildCores = lib.mkOption {
+            type = lib.types.ints.unsigned;
+            default = config.nix.settings.cores;
+            defaultText = lib.literalExpression "config.nix.settings.cores";
+            description = ''
+              Cores made available to each build (`NIX_BUILD_CORES`). 0 means
+              all available cores.
+            '';
+          };
+
+          buildDirAvailThreshold = lib.mkOption {
+            type = lib.types.float;
+            default = 10.0;
+            description = ''
+              Percentage of free space on the Nix build directory below which
+              jobs stop being scheduled on this machine.
+            '';
+          };
+
+          storeAvailThreshold = lib.mkOption {
+            type = lib.types.float;
+            default = 10.0;
+            description = ''
+              Percentage of free space on {file}`/nix/store` below which jobs
+              stop being scheduled on this machine.
+            '';
+          };
+
+          load1Threshold = lib.mkOption {
+            type = lib.types.float;
+            default = 8.0;
+            description = ''
+              Load1 above which jobs stop being scheduled on this machine. Only
+              used when PSI is unavailable.
+            '';
+          };
+
+          cpuPsiThreshold = lib.mkOption {
+            type = lib.types.float;
+            default = 75.0;
+            description = "CPU PSI over the last 10s above which jobs stop being scheduled on this machine.";
+          };
+
+          memPsiThreshold = lib.mkOption {
+            type = lib.types.float;
+            default = 80.0;
+            description = "Memory PSI over the last 10s above which jobs stop being scheduled on this machine.";
+          };
+
+          ioPsiThreshold = lib.mkOption {
+            type = lib.types.nullOr lib.types.float;
+            default = null;
+            description = ''
+              IO PSI over the last 10s above which jobs stop being scheduled on
+              this machine. `null` disables this check.
+            '';
+          };
+
+          systems = lib.mkOption {
+            type = lib.types.nullOr (lib.types.listOf lib.types.singleLineStr);
+            default = null;
+            example = [ "x86_64-linux" ];
+            description = ''
+              Systems this builder can build for. `null` reads `system` and
+              `extra-platforms` from Nix; an empty list advertises none.
+            '';
+          };
+
+          supportedFeatures = lib.mkOption {
+            type = lib.types.nullOr (lib.types.listOf lib.types.singleLineStr);
+            default = null;
+            example = [ "big-parallel" ];
+            description = ''
+              Features this builder supports. `null` reads `system-features`
+              from Nix; an empty list advertises none.
+            '';
+          };
+
+          mandatoryFeatures = lib.mkOption {
+            type = lib.types.listOf lib.types.singleLineStr;
+            default = [ ];
+            example = [ "FOD" ];
+            description = "Features a step must request to be scheduled on this builder.";
+          };
+
+          useSubstitutes = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            description = "Whether the builder substitutes paths instead of fetching them from the queue runner.";
+          };
+        };
+      };
+    };
+
+    authorizationFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to a file holding the authorization token, as an alternative to
+        {option}`mtls`. The token has to be listed in the queue runner's
+        {option}`services.hydra.queueRunner.settings.tokenPaths`.
+      '';
+    };
+
+    mtls = lib.mkOption {
+      default = null;
+      description = "mTLS material used to authenticate against the queue runner.";
+      type = lib.types.nullOr (
+        lib.types.submodule {
+          options = {
+            serverRootCaCertPath = lib.mkOption {
+              type = lib.types.path;
+              description = "Server root CA certificate path.";
+            };
+
+            clientCertPath = lib.mkOption {
+              type = lib.types.path;
+              description = "Client certificate path.";
+            };
+
+            clientKeyPath = lib.mkOption {
+              type = lib.types.path;
+              description = "Client key path.";
+            };
+
+            domainName = lib.mkOption {
+              type = lib.types.singleLineStr;
+              description = "Domain name the server certificate is validated against.";
+            };
+          };
+        }
+      );
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.hydra-builder = {
+      description = "Hydra build agent";
+      requires = [ "nix-daemon.socket" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ config.environment.etc."hydra/builder.toml".source ];
+
+      environment = {
+        NIX_REMOTE = "daemon";
+        RUST_BACKTRACE = "1";
+        # nix-store wants $HOME for its cache dir.
+        HOME = "/run/hydra-builder";
+      };
+
+      path = [ config.nix.package ];
+
+      serviceConfig = {
+        Type = "notify";
+        Restart = "always";
+        RestartSec = "5s";
+
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+            "--gateway-endpoint"
+            cfg.queueRunnerAddr
+            "--config-path"
+            "/etc/hydra/builder.toml"
+          ]
+          ++ lib.optionals (cfg.authorizationFile != null) [
+            "--authorization-file"
+            cfg.authorizationFile
+          ]
+          ++ lib.optionals (cfg.mtls != null) [
+            "--server-root-ca-cert-path"
+            cfg.mtls.serverRootCaCertPath
+            "--client-cert-path"
+            cfg.mtls.clientCertPath
+            "--client-key-path"
+            cfg.mtls.clientKeyPath
+            "--domain-name"
+            cfg.mtls.domainName
+          ]
+        );
+
+        User = user;
+        Group = "hydra";
+
+        RuntimeDirectory = "hydra-builder";
+
+        ReadWritePaths = [
+          "/nix/var/nix/gcroots/"
+          "/nix/var/nix/daemon-socket/socket"
+        ];
+        ReadOnlyPaths = [ "/nix/" ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    environment.etc."hydra/builder.toml".source = format.generate "builder.toml" (
+      lib.filterAttrsRecursive (_: v: v != null) cfg.settings
+    );
+
+    nix.settings.trusted-users = [ user ];
+
+    users = {
+      groups.hydra = { };
+      users.${user} = {
+        description = "Hydra build agent";
+        group = "hydra";
+        isSystemUser = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    conni2461
+    das_j
+    helsinki-Jo
+    mindavi
+  ];
+}
diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 76624d4bea7b..7485f134391b 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -7,21 +7,33 @@
 let
 
   cfg = config.services.hydra;
+  queueRunnerCfg = cfg.queueRunner;
+
+  toml = pkgs.formats.toml { };
 
   baseDir = "/var/lib/hydra";
 
   hydraConf = pkgs.writeScript "hydra.conf" cfg.extraConfig;
 
   hydraEnv = {
-    HYDRA_DBI = cfg.dbi;
+    HYDRA_DATABASE_URL = cfg.dbUrl;
     HYDRA_CONFIG = "${baseDir}/hydra.conf";
     HYDRA_DATA = "${baseDir}";
   };
 
+  # Appends `application_name` so queries can be attributed in pg_stat_activity.
+  # `%` is doubled because the value lands in systemd `Environment=`, where the
+  # percent-encoded socket path (`%2Frun%2Fpostgresql`) would be parsed as a
+  # specifier.
+  dbUrlWithAppName =
+    name:
+    lib.replaceStrings [ "%" ] [ "%%" ] (
+      cfg.dbUrl + (if lib.hasInfix "?" cfg.dbUrl then "&" else "?") + "application_name=${name}"
+    );
+
   env = {
     NIX_REMOTE = "daemon";
     PGPASSFILE = "${baseDir}/pgpass";
-    NIX_REMOTE_SYSTEMS = lib.concatStringsSep ":" cfg.buildMachinesFiles;
   }
   // lib.optionalAttrs (cfg.smtpHost != null) {
     EMAIL_SENDER_TRANSPORT = "SMTP";
@@ -40,9 +52,9 @@ let
     }
     // (lib.optionalAttrs cfg.debugServer { DBIC_TRACE = "1"; });
 
-  localDB = "dbi:Pg:dbname=hydra;user=hydra;";
+  localDbUrl = "postgres://hydra@%2Frun%2Fpostgresql:5432/hydra";
 
-  haveLocalDB = cfg.dbi == localDB;
+  haveLocalDB = cfg.dbUrl == localDbUrl;
 
   hydra-package =
     let
@@ -80,6 +92,16 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "hydra" "dbi" ] ''
+      Use `services.hydra.dbUrl`, which takes a postgres:// URL instead of a DBI string.
+    '')
+    (lib.mkRemovedOptionModule [ "services" "hydra" "buildMachinesFiles" ] ''
+      The queue runner no longer reads Nix build machines files. Builders now
+      connect to it via gRPC, see `services.hydra-builder`.
+    '')
+  ];
+
   ###### interface
   options = {
 
@@ -93,22 +115,102 @@ in
         '';
       };
 
-      dbi = lib.mkOption {
+      dbUrl = lib.mkOption {
         type = lib.types.str;
-        default = localDB;
-        example = "dbi:Pg:dbname=hydra;host=postgres.example.org;user=foo;";
+        default = localDbUrl;
+        example = "postgres://foo@postgres.example.org:5432/hydra";
         description = ''
-          The DBI string for Hydra database connection.
+          `postgres://` URL of the Hydra database.
 
-          NOTE: Attempts to set `application_name` will be overridden by
-          `hydra-TYPE` (where TYPE is e.g. `evaluator`, `queue-runner`,
-          etc.) in all hydra services to more easily distinguish where
-          queries are coming from.
+          An `application_name` query parameter is appended per service
+          (e.g. `hydra-evaluator`), so do not set one here.
         '';
       };
 
       package = lib.mkPackageOption pkgs "hydra" { };
 
+      evaluatorPackage = lib.mkPackageOption pkgs "hydra-evaluator" { };
+
+      evaluatorSettings = lib.mkOption {
+        description = ''
+          Settings for the evaluator, written to
+          {file}`/etc/hydra/evaluator.toml`.
+        '';
+        default = { };
+        type = lib.types.submodule {
+          freeformType = toml.type;
+          options = {
+            max_concurrent_evals = lib.mkOption {
+              type = lib.types.ints.positive;
+              default = 4;
+              description = "How many jobsets to evaluate at once.";
+            };
+          };
+        };
+      };
+
+      ws = {
+        enable =
+          lib.mkEnableOption "the WebSocket server streaming live build logs to the web interface"
+          // {
+            default = true;
+            example = false;
+          };
+
+        package = lib.mkPackageOption pkgs "hydra-ws" { };
+
+        settings = lib.mkOption {
+          description = ''
+            Settings for the WebSocket server, written to
+            {file}`/etc/hydra/ws.toml`.
+          '';
+          default = { };
+          type = lib.types.submodule {
+            options = {
+              dbUrl = lib.mkOption {
+                type = lib.types.singleLineStr;
+                default = cfg.dbUrl;
+                defaultText = lib.literalExpression "config.services.hydra.dbUrl";
+                description = "PostgreSQL database URL.";
+              };
+
+              maxDbConnections = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 128;
+                description = "Maximum number of PostgreSQL connections.";
+              };
+
+              idleGrace = lib.mkOption {
+                type = lib.types.int;
+                default = 128;
+                description = "Idle grace period in seconds before a log tail is stopped.";
+              };
+
+              hydraDataDir = lib.mkOption {
+                type = lib.types.path;
+                default = baseDir;
+                defaultText = lib.literalExpression ''"${baseDir}"'';
+                description = "Hydra data directory.";
+              };
+            };
+          };
+        };
+
+        bind = {
+          address = lib.mkOption {
+            type = lib.types.singleLineStr;
+            default = "[::1]";
+            description = "Address the WebSocket listener binds to.";
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 9283;
+            description = "Port the WebSocket listener binds to.";
+          };
+        };
+      };
+
       hydraURL = lib.mkOption {
         type = lib.types.str;
         description = ''
@@ -223,17 +325,6 @@ in
         description = "Directory that holds Hydra garbage collector roots.";
       };
 
-      buildMachinesFiles = lib.mkOption {
-        type = lib.types.listOf lib.types.path;
-        default = lib.optional (config.nix.buildMachines != [ ]) "/etc/nix/machines";
-        defaultText = lib.literalExpression ''lib.optional (config.nix.buildMachines != []) "/etc/nix/machines"'';
-        example = [
-          "/etc/nix/machines"
-          "/var/lib/hydra/provisioner/machines"
-        ];
-        description = "List of files containing build machines.";
-      };
-
       useSubstitutes = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -247,6 +338,324 @@ in
           are absolute trustworthy.
         '';
       };
+
+      queueRunner = {
+        package = lib.mkPackageOption pkgs "hydra-queue-runner" { };
+
+        settings = lib.mkOption {
+          description = ''
+            Reloadable settings for the queue runner, written to
+            {file}`/etc/hydra/queue-runner.toml`.
+          '';
+          default = { };
+          type = lib.types.submodule {
+            options = {
+              hydraDataDir = lib.mkOption {
+                type = lib.types.path;
+                default = baseDir;
+                defaultText = lib.literalExpression ''"${baseDir}"'';
+                description = "Hydra data directory.";
+              };
+
+              dbUrl = lib.mkOption {
+                type = lib.types.singleLineStr;
+                default = cfg.dbUrl;
+                defaultText = lib.literalExpression "config.services.hydra.dbUrl";
+                description = "PostgreSQL database URL.";
+              };
+
+              maxDbConnections = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 128;
+                description = "Maximum number of PostgreSQL connections.";
+              };
+
+              machineSortFn = lib.mkOption {
+                type = lib.types.enum [
+                  "SpeedFactorOnly"
+                  "CpuCoreCountWithSpeedFactor"
+                  "BogomipsWithSpeedFactor"
+                ];
+                default = "SpeedFactorOnly";
+                description = "Function used to sort machines.";
+              };
+
+              machineFreeFn = lib.mkOption {
+                type = lib.types.enum [
+                  "Dynamic"
+                  "DynamicWithMaxJobLimit"
+                  "Static"
+                ];
+                default = "Static";
+                description = ''Function used to determine "idle" machines.'';
+              };
+
+              stepSortFn = lib.mkOption {
+                type = lib.types.enum [
+                  "Legacy"
+                  "WithRdeps"
+                  "WithCriticalPath"
+                ];
+                default = "WithRdeps";
+                description = "Function used to sort steps.";
+              };
+
+              dispatchTriggerTimerInS = lib.mkOption {
+                type = lib.types.int;
+                default = 120;
+                description = ''
+                  Interval in seconds at which the dispatcher is triggered. A
+                  value <= 0 disables the timer, leaving the dispatcher to be
+                  triggered by queue changes only.
+                '';
+              };
+
+              queueTriggerTimerInS = lib.mkOption {
+                type = lib.types.int;
+                default = -1;
+                description = ''
+                  Interval in seconds at which the queue is triggered. A value
+                  <= 0 disables the timer, leaving the queue to be triggered by
+                  PostgreSQL notifications only.
+                '';
+              };
+
+              remoteStoreAddr = lib.mkOption {
+                type = lib.types.listOf lib.types.singleLineStr;
+                default = [ ];
+                description = "Remote store addresses.";
+              };
+
+              useSubstitutes = lib.mkOption {
+                type = lib.types.bool;
+                default = cfg.useSubstitutes;
+                defaultText = lib.literalExpression "config.services.hydra.useSubstitutes";
+                description = "Whether to substitute paths instead of building them.";
+              };
+
+              rootsDir = lib.mkOption {
+                type = lib.types.nullOr lib.types.path;
+                default = cfg.gcRootsDir;
+                defaultText = lib.literalExpression "config.services.hydra.gcRootsDir";
+                description = "Directory holding the garbage collector roots.";
+              };
+
+              maxRetries = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 5;
+                description = "Maximum number of retries for a build step.";
+              };
+
+              retryInterval = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 60;
+                description = "Interval in seconds after which a step may be retried.";
+              };
+
+              retryBackoff = lib.mkOption {
+                type = lib.types.float;
+                default = 3.0;
+                description = "Additional backoff on top of {option}`retryInterval`.";
+              };
+
+              maxUnsupportedTimeInS = lib.mkOption {
+                type = lib.types.ints.unsigned;
+                default = 120;
+                description = "Time in seconds after which unsupported steps are aborted.";
+              };
+
+              stopQueueRunAfterInS = lib.mkOption {
+                type = lib.types.int;
+                default = 60;
+                description = ''
+                  Seconds after which a queue run is interrupted early. A value
+                  <= 0 lets queue runs go on for as long as they need.
+                '';
+              };
+
+              maxConcurrentDownloads = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 5;
+                description = ''
+                  Maximum number of concurrent downloads per build. Raising this
+                  raises the queue runner's memory usage.
+                '';
+              };
+
+              concurrentUploadLimit = lib.mkOption {
+                type = lib.types.ints.positive;
+                default = 5;
+                description = "Maximum number of concurrent uploads to S3.";
+              };
+
+              tokenPaths = lib.mkOption {
+                type = lib.types.nullOr (lib.types.listOf lib.types.path);
+                default = null;
+                description = "Paths of the accepted authentication tokens.";
+              };
+
+              enableFodChecker = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                description = ''
+                  Whether to enable the fixed-output derivation checker, which
+                  collects FODs in a separate queue and schedules them on
+                  machines advertising the mandatory `FOD` feature.
+                '';
+              };
+
+              usePresignedUploads = lib.mkOption {
+                type = lib.types.bool;
+                default = false;
+                description = ''
+                  Whether builders upload to S3 themselves instead of the queue
+                  runner. Requires an S3 remote store as well as substitution on
+                  the builders, see {option}`forcedSubstituters`.
+                '';
+              };
+
+              overflowStore = lib.mkOption {
+                default = null;
+                description = ''
+                  Overflow S3 store. Steps referenced only by the listed jobsets
+                  are uploaded there instead of to the default store.
+                '';
+                type = lib.types.nullOr (
+                  lib.types.submodule {
+                    options = {
+                      store = lib.mkOption {
+                        type = lib.types.singleLineStr;
+                        example = "s3://overflow?region=eu-west-1";
+                        description = "S3 store URI of the overflow bucket.";
+                      };
+
+                      jobsets = lib.mkOption {
+                        type = lib.types.listOf lib.types.singleLineStr;
+                        default = [ ];
+                        example = [ "nixpkgs:trunk" ];
+                        description = "Jobsets (`project:jobset`) whose exclusive steps go to the overflow store.";
+                      };
+                    };
+                  }
+                );
+              };
+
+              forcedSubstituters = lib.mkOption {
+                type = lib.types.listOf lib.types.singleLineStr;
+                default = [ ];
+                description = ''
+                  Substituters every builder is required to have. Builders that
+                  do not enable `useSubstitutes` with these substituters are
+                  rejected.
+                '';
+              };
+
+              maxOutputSize = lib.mkOption {
+                type = lib.types.ints.unsigned;
+                default = 0;
+                description = ''
+                  Per-output NAR size limit in bytes. Builds exceeding it fail
+                  with `NarSizeLimitExceeded`. 0 disables the check.
+                '';
+              };
+
+              maxSilentTime = lib.mkOption {
+                type = lib.types.ints.unsigned;
+                default = 3600;
+                description = ''
+                  Default maximum silent time in seconds for builds without
+                  `meta.maxSilent`. Also used as a floor for dependency-only
+                  steps.
+                '';
+              };
+
+              buildTimeout = lib.mkOption {
+                type = lib.types.ints.unsigned;
+                default = 36000;
+                description = ''
+                  Default build timeout in seconds for builds without
+                  `meta.timeout`. Also used as a floor for dependency-only
+                  steps.
+                '';
+              };
+
+              maxLogSize = lib.mkOption {
+                type = lib.types.ints.unsigned;
+                default = 64 * 1024 * 1024;
+                description = ''
+                  Maximum build log size in bytes before a build fails with
+                  `LogLimitExceeded`.
+                '';
+              };
+            };
+          };
+        };
+
+        grpc = {
+          address = lib.mkOption {
+            type = lib.types.singleLineStr;
+            default = "[::1]";
+            description = ''
+              Address the gRPC listener binds to. Must be reachable from
+              machines running {option}`services.hydra-builder`.
+            '';
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 50051;
+            description = "Port the gRPC listener binds to.";
+          };
+        };
+
+        rest = {
+          address = lib.mkOption {
+            type = lib.types.singleLineStr;
+            default = "[::1]";
+            description = "Address the REST listener binds to.";
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 8080;
+            description = "Port the REST listener binds to.";
+          };
+        };
+
+        mtls = lib.mkOption {
+          default = null;
+          description = "mTLS material used to authenticate builders.";
+          type = lib.types.nullOr (
+            lib.types.submodule {
+              options = {
+                serverCertPath = lib.mkOption {
+                  type = lib.types.path;
+                  description = "Server certificate path.";
+                };
+
+                serverKeyPath = lib.mkOption {
+                  type = lib.types.path;
+                  description = "Server key path.";
+                };
+
+                clientCaCertPath = lib.mkOption {
+                  type = lib.types.path;
+                  description = "Client CA certificate path.";
+                };
+              };
+            }
+          );
+        };
+
+        awsCredentialsFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = ''
+            Path to an AWS credentials file, exported as
+            `AWS_SHARED_CREDENTIALS_FILE` to the queue runner.
+          '';
+        };
+      };
     };
 
   };
@@ -282,10 +691,16 @@ in
       description = "Hydra queue runner";
       group = "hydra";
       useDefaultShell = true;
-      home = "${baseDir}/queue-runner"; # really only to keep SSH happy
+      home = "${baseDir}/queue-runner";
       uid = config.ids.uids.hydra-queue-runner;
     };
 
+    users.users.hydra-ws = lib.mkIf cfg.ws.enable {
+      description = "Hydra WebSocket server";
+      group = "hydra";
+      isSystemUser = true;
+    };
+
     users.users.hydra-www = {
       description = "Hydra web server";
       group = "hydra";
@@ -303,6 +718,7 @@ in
       ''}
       gc_roots_dir = ${cfg.gcRootsDir}
       use-substitutes = ${if cfg.useSubstitutes then "1" else "0"}
+      queue_runner_endpoint = http://${queueRunnerCfg.rest.address}:${toString queueRunnerCfg.rest.port}
     '';
 
     environment.systemPackages = [ hydra-package ];
@@ -336,7 +752,7 @@ in
       requires = lib.optional haveLocalDB "postgresql.target";
       after = lib.optional haveLocalDB "postgresql.target";
       environment = env // {
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-init";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-init";
       };
       path = [ pkgs.util-linux ];
       preStart = ''
@@ -404,7 +820,7 @@ in
         pkgs.bzip2
       ];
       environment = serverEnv // {
-        HYDRA_DBI = "${serverEnv.HYDRA_DBI};application_name=hydra-server";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-server";
       };
       restartTriggers = [ hydraConf ];
       serviceConfig = {
@@ -420,38 +836,210 @@ in
     };
 
     systemd.services.hydra-queue-runner = {
+      description = "Hydra queue runner";
       wantedBy = [ "multi-user.target" ];
-      requires = [ "hydra-init.service" ];
+      requires = [
+        "hydra-init.service"
+        "nix-daemon.socket"
+        "hydra-queue-runner-rest.socket"
+        "hydra-queue-runner-grpc.socket"
+      ];
       after = [
         "hydra-init.service"
         "network.target"
       ];
-      path = [
-        config.nix.package
-        hydra-package
-        pkgs.bzip2
-        pkgs.hostname-debian
-        pkgs.openssh
-      ];
-      restartTriggers = [ hydraConf ];
-      environment = env // {
-        PGPASSFILE = "${baseDir}/pgpass-queue-runner"; # grrr
-        IN_SYSTEMD = "1"; # to get log severity levels
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-queue-runner";
+      reloadTriggers = [ config.environment.etc."hydra/queue-runner.toml".source ];
+
+      environment = {
+        NIX_REMOTE = "daemon";
+        RUST_BACKTRACE = "1";
+        # nix-store wants $HOME for its cache dir.
+        HOME = "/run/hydra-queue-runner";
+      }
+      // lib.optionalAttrs (queueRunnerCfg.awsCredentialsFile != null) {
+        AWS_SHARED_CREDENTIALS_FILE = queueRunnerCfg.awsCredentialsFile;
       };
+
       serviceConfig = {
-        ExecStart = "@${hydra-package}/bin/hydra-queue-runner hydra-queue-runner -v";
-        ExecStopPost = "${hydra-package}/bin/hydra-queue-runner --unlock";
-        User = "hydra-queue-runner";
+        Type = "notify";
         Restart = "always";
+        RestartSec = "5s";
         Slice = "system-hydra.slice";
 
-        # Ensure we can get core dumps.
-        LimitCORE = "infinity";
+        # One gRPC stream per builder plus DB pool. 1024 is easily exhausted.
+        LimitNOFILE = 65536;
+
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe queueRunnerCfg.package)
+            "--rest-bind"
+            "-"
+            "--grpc-bind"
+            "-"
+            "--config-path"
+            "/etc/hydra/queue-runner.toml"
+          ]
+          ++ lib.optionals (queueRunnerCfg.mtls != null) [
+            "--server-cert-path"
+            queueRunnerCfg.mtls.serverCertPath
+            "--server-key-path"
+            queueRunnerCfg.mtls.serverKeyPath
+            "--client-ca-cert-path"
+            queueRunnerCfg.mtls.clientCaCertPath
+          ]
+        );
+        ExecReload = "${pkgs.util-linux}/bin/kill -HUP $MAINPID";
+
+        User = "hydra-queue-runner";
+        Group = "hydra";
+
+        RuntimeDirectory = "hydra-queue-runner";
         WorkingDirectory = "${baseDir}/queue-runner";
+
+        # Created by hydra-init. StateDirectory= would chown ${baseDir}.
+        ReadWritePaths = [
+          "/nix/var/nix/gcroots/"
+          "/nix/var/nix/daemon-socket/socket"
+          "${baseDir}/build-logs/"
+          "${baseDir}/queue-runner/"
+        ]
+        ++ lib.optionals (lib.hasInfix "%2Frun%2Fpostgresql" queueRunnerCfg.settings.dbUrl) [
+          "/run/postgresql/.s.PGSQL.${toString config.services.postgresql.settings.port}"
+        ];
+        ReadOnlyPaths = [ "/nix/" ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0022";
       };
     };
 
+    systemd.sockets.hydra-queue-runner-rest = {
+      description = "Hydra queue runner REST socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = "${queueRunnerCfg.rest.address}:${toString queueRunnerCfg.rest.port}";
+        FileDescriptorName = "rest";
+        Service = "hydra-queue-runner.service";
+      };
+    };
+
+    systemd.sockets.hydra-queue-runner-grpc = {
+      description = "Hydra queue runner gRPC socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = "${queueRunnerCfg.grpc.address}:${toString queueRunnerCfg.grpc.port}";
+        FileDescriptorName = "grpc";
+        Service = "hydra-queue-runner.service";
+      };
+    };
+
+    environment.etc."hydra/queue-runner.toml".source = toml.generate "queue-runner.toml" (
+      lib.filterAttrsRecursive (_: v: v != null) queueRunnerCfg.settings
+    );
+
+    systemd.services.hydra-ws = lib.mkIf cfg.ws.enable {
+      description = "Hydra WebSocket server";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "hydra-ws.socket" ];
+      after = [
+        "hydra-init.service"
+        "network.target"
+      ];
+      reloadTriggers = [ config.environment.etc."hydra/ws.toml".source ];
+
+      serviceConfig = {
+        Type = "notify";
+        Restart = "always";
+        RestartSec = "5s";
+        Slice = "system-hydra.slice";
+
+        ExecStart = lib.escapeShellArgs [
+          (lib.getExe cfg.ws.package)
+          "--bind"
+          "-"
+          "--config-path"
+          "/etc/hydra/ws.toml"
+        ];
+
+        User = "hydra-ws";
+        Group = "hydra";
+
+        RuntimeDirectory = "hydra-ws";
+
+        ReadOnlyPaths = [ "${baseDir}/build-logs/" ];
+        ReadWritePaths = lib.optionals (lib.hasInfix "%2Frun%2Fpostgresql" cfg.ws.settings.dbUrl) [
+          "/run/postgresql/.s.PGSQL.${toString config.services.postgresql.settings.port}"
+        ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0022";
+      };
+    };
+
+    systemd.sockets.hydra-ws = lib.mkIf cfg.ws.enable {
+      description = "Hydra WebSocket socket";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = "${cfg.ws.bind.address}:${toString cfg.ws.bind.port}";
+        FileDescriptorName = "ws";
+        Service = "hydra-ws.service";
+      };
+    };
+
+    environment.etc."hydra/ws.toml" = lib.mkIf cfg.ws.enable {
+      source = toml.generate "ws.toml" (lib.filterAttrsRecursive (_: v: v != null) cfg.ws.settings);
+    };
+
     systemd.services.hydra-evaluator = {
       wantedBy = [ "multi-user.target" ];
       requires = [ "hydra-init.service" ];
@@ -461,17 +1049,31 @@ in
         "network.target"
         "network-online.target"
       ];
-      path = with pkgs; [
-        hostname-debian
-        hydra-package
-        jq
+      path = [
+        pkgs.hostname-debian
+        pkgs.jq
+        hydra-package # hydra-eval-jobset
+      ];
+      restartTriggers = [
+        hydraConf
+        config.environment.etc."hydra/evaluator.toml".source
       ];
-      restartTriggers = [ hydraConf ];
       environment = env // {
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-evaluator";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-evaluator";
       };
       serviceConfig = {
-        ExecStart = "@${hydra-package}/bin/hydra-evaluator hydra-evaluator";
+        ExecStart = lib.escapeShellArgs [
+          "@${lib.getExe cfg.evaluatorPackage}"
+          "hydra-evaluator"
+          "--config-path"
+          "/etc/hydra/evaluator.toml"
+        ];
+        ExecStopPost = lib.escapeShellArgs [
+          (lib.getExe cfg.evaluatorPackage)
+          "--config-path"
+          "/etc/hydra/evaluator.toml"
+          "--unlock"
+        ];
         User = "hydra";
         Restart = "always";
         WorkingDirectory = baseDir;
@@ -479,11 +1081,14 @@ in
       };
     };
 
+    environment.etc."hydra/evaluator.toml".source =
+      toml.generate "evaluator.toml" cfg.evaluatorSettings;
+
     systemd.services.hydra-update-gc-roots = {
       requires = [ "hydra-init.service" ];
       after = [ "hydra-init.service" ];
       environment = env // {
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-update-gc-roots";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-update-gc-roots";
       };
       serviceConfig = {
         ExecStart = "@${hydra-package}/bin/hydra-update-gc-roots hydra-update-gc-roots";
@@ -497,7 +1102,7 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "hydra-init.service" ];
       environment = env // {
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-send-stats";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-send-stats";
       };
       serviceConfig = {
         ExecStart = "@${hydra-package}/bin/hydra-send-stats hydra-send-stats";
@@ -514,7 +1119,7 @@ in
       path = [ pkgs.zstd ];
       environment = env // {
         PGPASSFILE = "${baseDir}/pgpass-queue-runner";
-        HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-notify";
+        HYDRA_DATABASE_URL = dbUrlWithAppName "hydra-notify";
       };
       serviceConfig = {
         ExecStart = "@${hydra-package}/bin/hydra-notify hydra-notify";
@@ -567,12 +1172,17 @@ in
 
     services.postgresql.enable = lib.mkIf haveLocalDB true;
 
-    services.postgresql.identMap = lib.optionalString haveLocalDB ''
-      hydra hydra hydra
-      hydra hydra-queue-runner hydra
-      hydra hydra-www hydra
-      hydra root hydra
-    '';
+    services.postgresql.identMap = lib.optionalString haveLocalDB (
+      ''
+        hydra hydra hydra
+        hydra hydra-queue-runner hydra
+        hydra hydra-www hydra
+        hydra root hydra
+      ''
+      + lib.optionalString cfg.ws.enable ''
+        hydra hydra-ws hydra
+      ''
+    );
 
     services.postgresql.authentication = lib.optionalString haveLocalDB ''
       local all hydra peer map=hydra
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index 60c7143acc29..b1d84d37c1ec 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -1,6 +1,6 @@
 {
   baseConfig =
-    { pkgs, ... }:
+    { config, pkgs, ... }:
     let
       trivialJob = pkgs.writeTextDir "trivial.nix" ''
         { trivial = derivation {
@@ -39,9 +39,19 @@
         hydraURL = "example.com";
         notificationSender = "example@example.com";
         extraConfig = ''
-          email_notification = 1
+          <email_notifications>
+            build = 1
+          </email_notifications>
         '';
       };
+
+      # Local build agent so that queued builds actually get executed.
+      services.hydra-builder = {
+        enable = true;
+        queueRunnerAddr = "http://[::1]:${toString config.services.hydra.queueRunner.grpc.port}";
+      };
+      systemd.services.hydra-builder.after = [ "hydra-queue-runner.service" ];
+
       services.postfix.enable = true;
       nix.settings.substituters = [ ];
       nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
index 91913102bd98..66f43ca2b338 100644
--- a/nixos/tests/hydra/default.nix
+++ b/nixos/tests/hydra/default.nix
@@ -21,9 +21,12 @@ in
     machine.wait_for_unit("postgresql.target")
     # test whether the actual hydra daemons are running
     machine.wait_for_unit("hydra-init.service")
-    machine.require_unit_state("hydra-queue-runner.service")
+    machine.wait_for_unit("hydra-queue-runner.service")
     machine.require_unit_state("hydra-evaluator.service")
     machine.require_unit_state("hydra-notify.service")
+    machine.wait_for_open_port(50051)
+    machine.wait_for_unit("hydra-builder.service")
+    machine.wait_for_unit("hydra-ws.service")
 
     machine.succeed("hydra-create-user admin --role admin --password admin")
 
@@ -37,8 +40,15 @@ in
         'curl -L -s http://localhost:3000/build/1 -H "Accept: application/json" |  jq .buildstatus | xargs test 0 -eq'
     )
 
+    # The web interface reads the machine list from the queue runner's REST
+    # endpoint, which it only knows about through `queue_runner_endpoint` in
+    # hydra.conf.
     machine.wait_until_succeeds(
-        'journalctl -eu hydra-notify.service -o cat | grep -q "sending mail notification to hydra@localhost"'
+        'curl -L -s http://localhost:3000/machines -H "Accept: application/json" | jq -e "length > 0"'
+    )
+
+    machine.wait_until_succeeds(
+        'journalctl -eu hydra-notify.service -o cat | grep -q "sending mail notification for changed build status to hydra@localhost"'
     )
   '';
 }
