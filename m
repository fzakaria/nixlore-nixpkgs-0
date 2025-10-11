From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/radicle-ci-broker: init module
Date: Sat, 11 Oct 2025 19:30:21 +0000
Message-ID: <451097.patch.2aea43ca98ae@nixpkgs.nixlore.dev>
In-Reply-To: <451097@nixpkgs.nixlore.dev>
References: <451097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451097/commits/2aea43ca98ae23574bcc30bd1b84c02254f7ff95
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit acb76ed4d12d6e8f23067b64d31db71239be1c6f)
---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../radicle/ci-broker.nix                     | 253 ++++++++++++++++++
 3 files changed, 256 insertions(+)
 create mode 100644 nixos/modules/services/continuous-integration/radicle/ci-broker.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ad47d63f8b14..1c25c0786ec6 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -16,6 +16,8 @@
 
 - [go-httpbin](https://github.com/mccutchen/go-httpbin), a reasonably complete and well-tested golang port of httpbin, with zero dependencies outside the go stdlib. Available as [services.go-httpbin](#opt-services.go-httpbin.enable).
 
+- [radicle-ci-broker](https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8), runs CI for repositories in the local [Radicle](https://radicle.xyz/) node. Available as [services.radicle.ci.broker.enable](#opt-services.radicle.ci.broker.enable).
+
 - [qBittorrent](https://www.qbittorrent.org/), is a bittorrent client programmed in C++ / Qt that uses libtorrent by Arvid Norberg. Available as [services.qbittorrent](#opt-services.qbittorrent.enable).
 
 - [conman](https://github.com/dun/conman), a serial console management program. Available as [services.conman](#opt-services.conman.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7f2c53a1b2c..50b7bb3bb5ef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -496,6 +496,7 @@
   ./services/continuous-integration/jenkins/default.nix
   ./services/continuous-integration/jenkins/job-builder.nix
   ./services/continuous-integration/jenkins/slave.nix
+  ./services/continuous-integration/radicle/ci-broker.nix
   ./services/continuous-integration/woodpecker/agents.nix
   ./services/continuous-integration/woodpecker/server.nix
   ./services/databases/aerospike.nix
diff --git a/nixos/modules/services/continuous-integration/radicle/ci-broker.nix b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
new file mode 100644
index 000000000000..9f428dfac92d
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/radicle/ci-broker.nix
@@ -0,0 +1,253 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.radicle.ci.broker;
+
+  settingsFormat = pkgs.formats.json { };
+  configFile = pkgs.runCommand "ci-broker.json" { } (
+    ''
+      cp ${settingsFormat.generate "ci-broker.json" cfg.settings} $out
+    ''
+    + lib.optionalString cfg.checkConfig ''
+      ${lib.getExe' cfg.package "cib"} --config $out config
+    ''
+  );
+
+  RAD_HOME = "/var/lib/radicle";
+
+  # Convenient wrapper to run `cibtool` in the namespaces of `radicle-ci-broker.service`
+  cibtool-system = pkgs.writeShellScriptBin "cibtool-system" ''
+    set -o allexport
+    ${lib.toShellVars {
+      inherit RAD_HOME;
+      HOME = RAD_HOME;
+    }}
+    # Note that --env is not used to preserve host's envvars like $TERM
+    exec ${lib.getExe' pkgs.util-linux "nsenter"} -a \
+      -t "$(${lib.getExe' config.systemd.package "systemctl"} show -P MainPID radicle-ci-broker.service)" \
+      -S "$(${lib.getExe' config.systemd.package "systemctl"} show -P UID radicle-ci-broker.service)" \
+      -G "$(${lib.getExe' config.systemd.package "systemctl"} show -P GID radicle-ci-broker.service)" \
+      ${lib.getExe' cfg.package "cibtool"} --db ${lib.escapeShellArg cfg.settings.db} "$@"
+  '';
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ defelo ];
+
+  options.services.radicle.ci.broker = {
+    enable = lib.mkEnableOption "radicle-ci-broker";
+
+    package = lib.mkPackageOption pkgs "radicle-ci-broker" { };
+
+    stateDir = lib.mkOption {
+      type = lib.types.path;
+      description = "State directory of radicle-ci-broker.";
+      default = "/var/lib/radicle-ci";
+    };
+
+    logDir = lib.mkOption {
+      type = lib.types.path;
+      description = "Log directory of radicle-ci-broker.";
+      default = "/var/log/radicle-ci";
+    };
+
+    enableHardening = lib.mkEnableOption "systemd hardening" // {
+      default = true;
+      example = false;
+    };
+
+    checkConfig =
+      lib.mkEnableOption "checking the {file}`ci-broker.yaml` file resulting from [](#opt-services.radicle.ci.broker.settings)"
+      // {
+        default = true;
+        example = false;
+      };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          db = lib.mkOption {
+            type = lib.types.path;
+            description = "Database file path.";
+            defaultText = lib.literalExpression ''"''${config.services.radicle.ci.broker.stateDir}/ci-broker.db"'';
+          };
+
+          report_dir = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            description = "Directory where HTML and JSON report pages are written.";
+            defaultText = lib.literalExpression ''"''${config.services.radicle.ci.broker.stateDir}/reports"'';
+          };
+
+          adapters = lib.mkOption {
+            type = lib.types.attrsOf (
+              lib.types.submodule {
+                freeformType = settingsFormat.type;
+
+                options = {
+                  command = lib.mkOption {
+                    type = lib.types.str;
+                    description = "Adapter command to run.";
+                  };
+                  env = lib.mkOption {
+                    type = lib.types.attrsOf settingsFormat.type;
+                    description = "Environment variables to add when running the adapter.";
+                    default = { };
+                  };
+                };
+              }
+            );
+            description = "CI adapters.";
+            default = { };
+          };
+
+          triggers = lib.mkOption {
+            type = lib.types.listOf (
+              lib.types.submodule {
+                freeformType = settingsFormat.type;
+
+                options = {
+                  adapter = lib.mkOption {
+                    type = lib.types.str;
+                    description = "Adapter name.";
+                  };
+
+                  filters = lib.mkOption {
+                    type = lib.types.listOf settingsFormat.type;
+                    description = "Trigger filter.";
+                  };
+                };
+              }
+            );
+            description = "CI triggers.";
+            default = [ ];
+          };
+        };
+      };
+      description = ''
+        Configuration of radicle-ci-broker.
+        See <https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:zwTxygwuz5LDGBq255RA2CbNGrz8/tree/doc/userguide.md#configuration> for more information.
+      '';
+      default = { };
+      example = lib.literalExpression ''
+        {
+          adapters.native = {
+            command = lib.getExe pkgs.radicle-native-ci;
+            config = { };
+            config_env = "RADICLE_NATIVE_CI";
+            env.PATH = lib.makeBinPath (with pkgs; [ bash coreutils ]);
+          };
+
+          triggers = [
+            {
+              adapter = "native";
+              filters = [
+                {
+                  And = [
+                    { HasFile = ".radicle/native.yaml"; }
+                    { Node = "z6MkgEMYod7Hxfy9qCvDv5hYHkZ4ciWmLFgfvm3Wn1b2w2FV"; }
+                    {
+                      Or = [
+                        "DefaultBranch"
+                        "PatchCreated"
+                        "PatchUpdated"
+                      ];
+                    }
+                  ];
+                }
+              ];
+            }
+          ];
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.services.radicle.enable;
+        message = "radicle-ci-broker requires a local radicle node to be running.";
+      }
+    ];
+
+    services.radicle.ci.broker.settings = {
+      db = lib.mkDefault "${cfg.stateDir}/ci-broker.db";
+      report_dir = lib.mkDefault "${cfg.stateDir}/reports";
+    };
+
+    systemd.services.radicle-ci-broker = {
+      wantedBy = [ "multi-user.target" ];
+
+      bindsTo = [ "radicle-node.service" ];
+      after = [ "radicle-node.service" ];
+
+      environment = { inherit RAD_HOME; };
+
+      serviceConfig = lib.mkMerge [
+        {
+          User = config.users.users.radicle.name;
+          Group = config.users.groups.radicle.name;
+          Restart = "always";
+
+          StateDirectory = lib.mkIf (cfg.stateDir == "/var/lib/radicle-ci") "radicle-ci";
+          LogsDirectory = lib.mkIf (cfg.logDir == "/var/log/radicle-ci") "radicle-ci";
+          RuntimeDirectory = "radicle-ci-broker";
+          WorkingDirectory = "/run/radicle-ci-broker";
+
+          BindReadOnlyPaths = config.systemd.services.radicle-node.serviceConfig.BindReadOnlyPaths;
+          ReadWritePaths = [ RAD_HOME ];
+
+          ExecStart = "${lib.getExe' cfg.package "cib"} --config ${configFile} process-events";
+        }
+
+        (lib.mkIf cfg.enableHardening {
+          AmbientCapabilities = "";
+          CapabilityBoundingSet = [ "" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [ "AF_INET AF_INET6 AF_UNIX" ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          UMask = "0066";
+        })
+      ];
+    };
+
+    systemd.tmpfiles.settings.radicle-ci-broker.${cfg.settings.report_dir}.d = {
+      user = config.users.users.radicle.name;
+      group = config.users.groups.radicle.name;
+    };
+
+    environment.systemPackages = [ cibtool-system ];
+  };
+}
