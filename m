From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] nixos/kopia: replace paths with per-`snapshots.<name>` submodule
Date: Fri, 27 Feb 2026 16:46:26 +0000
Message-ID: <494870.patch.d57caca38335@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/d57caca383358542e3d338ab47c4dbece8314561
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part 2 of the refactor.
Service names become `kopia-snapshot-<backup>-<snapshot>.service`.
Snapshots wait for the policy unit so timer-triggered runs see fresh policies.
---
 .../modules/services/backup/kopia/default.nix |  16 +-
 .../backup/kopia/snapshot-service.nix         | 367 +++++++++++-------
 nixos/tests/kopia.nix                         | 116 ++++--
 3 files changed, 307 insertions(+), 192 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/default.nix b/nixos/modules/services/backup/kopia/default.nix
index deafd7341781..f5839aa7b254 100644
--- a/nixos/modules/services/backup/kopia/default.nix
+++ b/nixos/modules/services/backup/kopia/default.nix
@@ -62,16 +62,16 @@
               enable = true;
               serverPasswordFile = "/run/secrets/kopia-server-password";
             };
-            paths = [ "/persistent" ];
-            policy = {
+            snapshots.persistent.path = "/persistent";
+            policies.entries."(global)" = {
               retention = {
-                keep-latest = 5;
-                keep-daily = 30;
-                keep-weekly = 4;
-                keep-monthly = 3;
-                keep-annual = 0;
+                keepLatest = 5;
+                keepDaily = 30;
+                keepWeekly = 4;
+                keepMonthly = 3;
+                keepAnnual = 0;
               };
-              compression = "pgzip";
+              compression.compressorName = "pgzip";
             };
           };
         }
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index 6a11f395f294..6d6a2aa84e22 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -13,167 +13,244 @@ in
   options.services.kopia.backups = lib.mkOption {
     type = lib.types.attrsOf (
       lib.types.submodule {
-        options = {
-          paths = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = ''
-              Paths to back up with Kopia snapshots.
-            '';
-            example = [
-              "/home"
-              "/var/lib/postgresql"
-            ];
-          };
+        options.snapshots = lib.mkOption {
+          type = lib.types.attrsOf (
+            lib.types.submodule {
+              options = {
+                path = lib.mkOption {
+                  type = lib.types.str;
+                  description = "Path to back up with `kopia snapshot create`.";
+                  example = "/home";
+                };
 
-          extraSnapshotArgs = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            description = ''
-              Extra arguments passed to `kopia snapshot create`.
-            '';
-          };
+                user = lib.mkOption {
+                  type = with lib.types; nullOr str;
+                  default = null;
+                  description = ''
+                    OS user the systemd snapshot service runs as. Defaults to
+                    the enclosing backup's {option}`user`. The user component
+                    of the kopia source identifier (`user@host:/path`) is
+                    derived from this by default; override independently with
+                    {option}`source.user`.
+                  '';
+                };
 
-          backupPrepareCommand = lib.mkOption {
-            type = with lib.types; nullOr str;
-            default = null;
-            description = ''
-              A script that must run before starting the backup process.
-            '';
-          };
+                source = {
+                  user = lib.mkOption {
+                    type = with lib.types; nullOr str;
+                    default = null;
+                    description = ''
+                      User component of the kopia source identifier
+                      (`user@host:/path`). Defaults to the effective
+                      {option}`user`. Set this when you want the OS user the
+                      snapshot runs as to differ from the logical user the
+                      snapshot is registered under in the repository.
+                    '';
+                  };
 
-          backupCleanupCommand = lib.mkOption {
-            type = with lib.types; nullOr str;
-            default = null;
-            description = ''
-              A script that must run after finishing the backup process.
-              This runs in ExecStopPost, so it executes even if the backup fails.
-            '';
-          };
+                  host = lib.mkOption {
+                    type = with lib.types; nullOr str;
+                    default = null;
+                    description = ''
+                      Host component of the kopia source identifier
+                      (`user@host:/path`). Defaults to
+                      {option}`networking.hostName`. Set this to consolidate
+                      snapshots from multiple machines under one logical
+                      hostname.
+                    '';
+                  };
 
-          nice = lib.mkOption {
-            type = lib.types.ints.between (-20) 19;
-            default = 19;
-            description = ''
-              Niceness value for the backup service process.
-              See {manpage}`nice(1)`.
-            '';
-          };
+                  path = lib.mkOption {
+                    type = with lib.types; nullOr str;
+                    default = null;
+                    description = ''
+                      Path component of the kopia source identifier
+                      (`user@host:/path`). Defaults to {option}`path` (the
+                      filesystem location being walked). Set this when the
+                      logical identity of the snapshot should differ from the
+                      physical path, e.g. to make snapshots portable across
+                      machines that mount the same source under different
+                      paths.
+                    '';
+                  };
+                };
 
-          ioSchedulingClass = lib.mkOption {
-            type = lib.types.enum [
-              "idle"
-              "best-effort"
-              "realtime"
-              "none"
-            ];
-            default = "idle";
-            description = ''
-              I/O scheduling class for the backup service (see {manpage}`ionice(1)`).
-              Note that this only takes effect with the CFQ I/O scheduler.
-              NVMe drives typically use mq-deadline or none, which do not
-              honor this setting. Use {option}`ioWeight` instead on such
-              systems.
-              Set to `"none"` to leave unset.
-            '';
-          };
+                extraSnapshotArgs = lib.mkOption {
+                  type = lib.types.listOf lib.types.str;
+                  default = [ ];
+                  description = "Extra arguments passed to `kopia snapshot create`.";
+                };
 
-          ioWeight = lib.mkOption {
-            type = with lib.types; nullOr (ints.between 1 10000);
-            default = 10;
-            description = ''
-              cgroup v2 I/O weight for the backup service (1–10000, default 100).
-              Lower values mean lower I/O priority. This works with modern I/O
-              schedulers (mq-deadline, bfq, none) where {option}`ioSchedulingClass`
-              has no effect.
-              Set to `null` to leave unset.
-            '';
-          };
+                backupPrepareCommand = lib.mkOption {
+                  type = with lib.types; nullOr str;
+                  default = null;
+                  description = "Script that runs before starting the snapshot.";
+                };
 
-          timerConfig = lib.mkOption {
-            type = lib.types.nullOr (lib.types.attrsOf unitOption);
-            default = {
-              OnCalendar = "daily";
-              Persistent = true;
-            };
-            description = ''
-              When to run the backup. See {manpage}`systemd.timer(5)` for details.
-              If null no timer is created and the backup will only run when
-              explicitly started.
-            '';
-            example = {
-              OnCalendar = "00:05";
-              RandomizedDelaySec = "5h";
-              Persistent = true;
-            };
-          };
+                backupCleanupCommand = lib.mkOption {
+                  type = with lib.types; nullOr str;
+                  default = null;
+                  description = ''
+                    Script that runs after the snapshot finishes (ExecStopPost,
+                    so it executes even if the snapshot fails).
+                  '';
+                };
+
+                nice = lib.mkOption {
+                  type = lib.types.ints.between (-20) 19;
+                  default = 19;
+                  description = "Niceness value for the snapshot service. See {manpage}`nice(1)`.";
+                };
+
+                ioSchedulingClass = lib.mkOption {
+                  type = lib.types.enum [
+                    "idle"
+                    "best-effort"
+                    "realtime"
+                    "none"
+                  ];
+                  default = "idle";
+                  description = ''
+                    I/O scheduling class for the snapshot service (see
+                    {manpage}`ionice(1)`). Only effective with the CFQ I/O
+                    scheduler; use {option}`ioWeight` instead on systems with
+                    mq-deadline / bfq / none. Set to `"none"` to leave unset.
+                  '';
+                };
+
+                ioWeight = lib.mkOption {
+                  type = with lib.types; nullOr (ints.between 1 10000);
+                  default = 10;
+                  description = ''
+                    cgroup v2 I/O weight for the snapshot service (1-10000).
+                    Set to `null` to leave unset.
+                  '';
+                };
+
+                timer = {
+                  enable = lib.mkOption {
+                    type = lib.types.bool;
+                    default = false;
+                    description = ''
+                      Whether to create a systemd timer for this snapshot.
+                      Off by default. Flip this on to schedule
+                      recurring snapshots via {option}`timer.options`.
+
+                      Keep in mind that kopia has its own in-built
+                      scheduler. It's advised to turn it off for
+                      snapshots you intend to manage via systemd
+                      to avoid redundant snapshots.
+                    '';
+                  };
+                  options = lib.mkOption {
+                    type = lib.types.attrsOf unitOption;
+                    default = {
+                      OnCalendar = "daily";
+                      Persistent = true;
+                    };
+                    description = "When to run the snapshot. See {manpage}`systemd.timer(5)`.";
+                    example = {
+                      OnCalendar = "00:05";
+                      RandomizedDelaySec = "5h";
+                      Persistent = true;
+                    };
+                  };
+                };
+              };
+            }
+          );
+          default = { };
+          description = ''
+            Snapshots to take against this backup's repository. Each entry
+            produces a `kopia-snapshot-<backupName>-<snapshotName>.service` unit
+            (and optional matching `.timer`).
+          '';
+          example = lib.literalExpression ''
+            {
+              home = {
+                path = "/home";
+                timer.options.OnCalendar = "hourly";
+              };
+              db = {
+                path = "/var/lib/postgresql";
+                user = "postgres";
+              };
+            }
+          '';
         };
       }
     );
   };
 
   config = lib.mkIf (cfg.backups != { }) {
-    systemd.timers = lib.mapAttrs' (
-      name: backup:
-      lib.nameValuePair "kopia-snapshot-${name}" {
-        wantedBy = [ "timers.target" ];
-        inherit (backup) timerConfig;
-      }
-    ) (lib.filterAttrs (_: b: b.timerConfig != null && b.paths != [ ]) cfg.backups);
-
-    systemd.services = lib.mapAttrs' (
-      name: backup:
-      let
-        kopiaExe = lib.getExe cfg.package;
-        extraArgs = lib.concatStringsSep " " (map lib.escapeShellArg backup.extraSnapshotArgs);
-        snapshotScript = ''
-          set -euo pipefail
-          export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+    systemd.timers = lib.concatMapAttrs (
+      backupName: backup:
+      lib.concatMapAttrs (
+        snapName: snapshot:
+        lib.optionalAttrs snapshot.timer.enable {
+          "kopia-snapshot-${backupName}-${snapName}" = {
+            wantedBy = [ "timers.target" ];
+            timerConfig = snapshot.timer.options;
+          };
+        }
+      ) backup.snapshots
+    ) cfg.backups;
 
-          ${lib.concatMapStringsSep "\n" (path: ''
-            ${kopiaExe} snapshot create ${lib.escapeShellArg path} ${extraArgs}
-          '') backup.paths}
-        '';
-      in
-      lib.nameValuePair "kopia-snapshot-${name}" (
+    systemd.services = lib.concatMapAttrs (
+      backupName: backup:
+      lib.concatMapAttrs (
+        snapName: snapshot:
+        let
+          kopiaExe = lib.getExe cfg.package;
+          user = if snapshot.user != null then snapshot.user else backup.user;
+          sourceUser = if snapshot.source.user != null then snapshot.source.user else user;
+          sourceHost =
+            if snapshot.source.host != null then snapshot.source.host else config.networking.hostName;
+          sourcePath = if snapshot.source.path != null then snapshot.source.path else snapshot.path;
+          source = "${sourceUser}@${sourceHost}:${sourcePath}";
+          extraArgs = lib.concatStringsSep " " (
+            [ "--override-source=${lib.escapeShellArg source}" ]
+            ++ map lib.escapeShellArg snapshot.extraSnapshotArgs
+          );
+        in
         {
-          description = "Kopia snapshot for ${name}";
-          requires = [ "kopia-repository-${name}.service" ];
-          after = [ "kopia-repository-${name}.service" ];
-          environment = {
-            KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
-          };
-          restartIfChanged = false;
-          script = snapshotScript;
-          serviceConfig = {
-            Type = "oneshot";
-            User = backup.user;
-            StateDirectory = "kopia/${name}";
-            PrivateTmp = true;
-            NoNewPrivileges = true;
-            ProtectSystem = "strict";
-            ReadWritePaths = [
-              "/var/lib/kopia/${name}"
-            ]
-            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
-          }
-          // {
-            Nice = backup.nice;
-          }
-          // lib.optionalAttrs (backup.ioSchedulingClass != "none") {
-            IOSchedulingClass = backup.ioSchedulingClass;
-          }
-          // lib.optionalAttrs (backup.ioWeight != null) {
-            IOWeight = backup.ioWeight;
+          "kopia-snapshot-${backupName}-${snapName}" = {
+            description = "Kopia snapshot ${snapName} for ${backupName}";
+            requires = [ "kopia-repository-${backupName}.service" ];
+            wants = [ "kopia-policy-${backupName}.service" ];
+            after = [
+              "kopia-repository-${backupName}.service"
+              "kopia-policy-${backupName}.service"
+            ];
+            environment = {
+              KOPIA_CONFIG_PATH = "/var/lib/kopia/${backupName}/repository.config";
+            };
+            restartIfChanged = false;
+            preStart = lib.mkIf (snapshot.backupPrepareCommand != null) snapshot.backupPrepareCommand;
+            postStop = lib.mkIf (snapshot.backupCleanupCommand != null) snapshot.backupCleanupCommand;
+            script = ''
+              set -euo pipefail
+              export KOPIA_PASSWORD="$(cat ${lib.escapeShellArg backup.passwordFile})"
+              ${kopiaExe} snapshot create ${lib.escapeShellArg snapshot.path} ${extraArgs}
+            '';
+            serviceConfig = {
+              Type = "oneshot";
+              User = user;
+              StateDirectory = "kopia/${backupName}";
+              PrivateTmp = true;
+              NoNewPrivileges = true;
+              ProtectSystem = "strict";
+              ReadWritePaths = [
+                "/var/lib/kopia/${backupName}"
+              ]
+              ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+              Nice = snapshot.nice;
+              IOSchedulingClass = lib.mkIf (snapshot.ioSchedulingClass != "none") snapshot.ioSchedulingClass;
+              IOWeight = lib.mkIf (snapshot.ioWeight != null) snapshot.ioWeight;
+            };
           };
         }
-        // lib.optionalAttrs (backup.backupPrepareCommand != null) {
-          preStart = backup.backupPrepareCommand;
-        }
-        // lib.optionalAttrs (backup.backupCleanupCommand != null) {
-          postStop = backup.backupCleanupCommand;
-        }
-      )
-    ) (lib.filterAttrs (_: b: b.paths != [ ]) cfg.backups);
+      ) backup.snapshots
+    ) cfg.backups;
   };
 }
diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index cee3e87374d7..5f174430273a 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -103,16 +103,18 @@ in
         filesystem-basic = {
           repository.filesystem.path = "/var/lib/kopia-repo";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
         };
 
         # Test: filesystem with policy
         with-policy = {
           repository.filesystem.path = "/var/lib/kopia-repo-policy";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
           policies.entries."(global)" = {
             retention.keepDaily = 3;
             compression.compressorName = "zstd";
@@ -123,8 +125,9 @@ in
         with-web = {
           repository.filesystem.path = "/var/lib/kopia-repo-web";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
           web.enable = true;
           web.serverPasswordFile = webPasswordFile;
         };
@@ -133,10 +136,11 @@ in
         with-hooks = {
           repository.filesystem.path = "/var/lib/kopia-repo-hooks";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
-          backupPrepareCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/prepare-ran";
-          backupCleanupCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/cleanup-ran";
+          snapshots.default = {
+            path = "/opt";
+            backupPrepareCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/prepare-ran";
+            backupCleanupCommand = "#!/bin/sh\ntouch /var/lib/kopia/with-hooks/cleanup-ran";
+          };
         };
 
         # Test: SFTP backend
@@ -149,8 +153,9 @@ in
             knownHostsFile = "/root/.ssh/known_hosts";
           };
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
         };
 
         # Test: WebDAV backend
@@ -161,8 +166,9 @@ in
             passwordFile = webdavPasswordFile;
           };
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
         };
 
         # Test: S3 backend (via MinIO)
@@ -175,35 +181,52 @@ in
             disableTLS = true;
           };
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
         };
 
-        # Test: timer (uses default timerConfig)
+        # Test: timer enabled (verifies snapshots.<name>.timer.enable + default schedule)
         with-timer = {
           repository.filesystem.path = "/var/lib/kopia-repo-timer";
           inherit passwordFile;
-          paths = [ "/opt" ];
+          snapshots.default = {
+            path = "/opt";
+            timer.enable = true;
+          };
         };
 
         # Test: extra snapshot args
         with-extra-args = {
           repository.filesystem.path = "/var/lib/kopia-repo-extra-args";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
-          extraSnapshotArgs = [
-            "--parallel=1"
-            "--description=test-snapshot"
-          ];
+          snapshots.default = {
+            path = "/opt";
+            extraSnapshotArgs = [
+              "--parallel=1"
+              "--description=test-snapshot"
+            ];
+          };
+        };
+
+        # Test: kopia source identifier overrides (source.user / source.host)
+        with-source-override = {
+          repository.filesystem.path = "/var/lib/kopia-repo-source-override";
+          inherit passwordFile;
+          snapshots.default = {
+            path = "/opt";
+            source.user = "logical-user";
+            source.host = "logical-host";
+          };
         };
 
         # Test: expanded policy options
         with-expanded-policy = {
           repository.filesystem.path = "/var/lib/kopia-repo-expanded-policy";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
           policies.entries."(global)" = {
             retention = {
               keepDaily = 7;
@@ -229,8 +252,9 @@ in
         with-web-custom-port = {
           repository.filesystem.path = "/var/lib/kopia-repo-web-custom";
           inherit passwordFile;
-          paths = [ "/opt" ];
-          timerConfig = null;
+          snapshots.default = {
+            path = "/opt";
+          };
           web = {
             enable = true;
             address = "127.0.0.1:9999";
@@ -257,24 +281,24 @@ in
 
     with subtest("service-properties: verify hardening on snapshot service"):
         machine.succeed(
-            "systemctl show -p Nice --value kopia-snapshot-filesystem-basic.service"
+            "systemctl show -p Nice --value kopia-snapshot-filesystem-basic-default.service"
             " | grep -q '^19$'"
         )
         machine.succeed(
-            "systemctl show -p ProtectSystem --value kopia-snapshot-filesystem-basic.service"
+            "systemctl show -p ProtectSystem --value kopia-snapshot-filesystem-basic-default.service"
             " | grep -q 'strict'"
         )
         machine.succeed(
-            "systemctl show -p NoNewPrivileges --value kopia-snapshot-filesystem-basic.service"
+            "systemctl show -p NoNewPrivileges --value kopia-snapshot-filesystem-basic-default.service"
             " | grep -q 'yes'"
         )
 
     with subtest("with-timer: timer unit is active"):
-        machine.require_unit_state("kopia-snapshot-with-timer.timer", "active")
+        machine.require_unit_state("kopia-snapshot-with-timer-default.timer", "active")
 
     with subtest("filesystem-basic: repository connect and snapshot"):
         machine.succeed("systemctl start kopia-repository-filesystem-basic.service")
-        machine.succeed("systemctl start kopia-snapshot-filesystem-basic.service")
+        machine.succeed("systemctl start kopia-snapshot-filesystem-basic-default.service")
         machine.succeed(
             "${kopiaEnv "filesystem-basic"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
@@ -289,7 +313,7 @@ in
         # Create repo directory on server
         server.succeed("mkdir -p /home/kopia/repo && chown kopia:users /home/kopia/repo")
         machine.succeed("systemctl start kopia-repository-sftp.service")
-        machine.succeed("systemctl start kopia-snapshot-sftp.service")
+        machine.succeed("systemctl start kopia-snapshot-sftp-default.service")
         machine.succeed(
             "${kopiaEnv "sftp"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
@@ -299,7 +323,7 @@ in
         server.wait_for_unit("nginx.service")
         server.wait_for_open_port(8080)
         machine.succeed("systemctl start kopia-repository-webdav.service")
-        machine.succeed("systemctl start kopia-snapshot-webdav.service")
+        machine.succeed("systemctl start kopia-snapshot-webdav-default.service")
         machine.succeed(
             "${kopiaEnv "webdav"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
@@ -314,7 +338,7 @@ in
         )
         server.succeed("${pkgs.minio-client}/bin/mc mb local/kopia-test")
         machine.succeed("systemctl start kopia-repository-s3.service")
-        machine.succeed("systemctl start kopia-snapshot-s3.service")
+        machine.succeed("systemctl start kopia-snapshot-s3-default.service")
         machine.succeed(
             "${kopiaEnv "s3"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
@@ -322,7 +346,7 @@ in
 
     with subtest("with-hooks: prepare and cleanup commands execute"):
         machine.succeed("systemctl start kopia-repository-with-hooks.service")
-        machine.succeed("systemctl start kopia-snapshot-with-hooks.service")
+        machine.succeed("systemctl start kopia-snapshot-with-hooks-default.service")
         machine.succeed("test -e /var/lib/kopia/with-hooks/prepare-ran")
         machine.succeed("test -e /var/lib/kopia/with-hooks/cleanup-ran")
         machine.succeed(
@@ -332,7 +356,7 @@ in
 
     with subtest("with-extra-args: extra snapshot args applied"):
         machine.succeed("systemctl start kopia-repository-with-extra-args.service")
-        machine.succeed("systemctl start kopia-snapshot-with-extra-args.service")
+        machine.succeed("systemctl start kopia-snapshot-with-extra-args-default.service")
         machine.succeed(
             "${kopiaEnv "with-extra-args"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
@@ -343,6 +367,20 @@ in
             " | jq -e '.[0].description == \"test-snapshot\"'"
         )
 
+    with subtest("with-source-override: snapshot registers under overridden source identifier"):
+        machine.succeed("systemctl start kopia-snapshot-with-source-override-default.service")
+        machine.succeed(
+            "${kopiaEnv "with-source-override"}"
+            " kopia snapshot list logical-user@logical-host:/opt --json"
+            " | jq -e 'length >= 1'"
+        )
+        # And NOT under the OS-derived identifier
+        machine.succeed(
+            "${kopiaEnv "with-source-override"}"
+            " kopia snapshot list root@machine:/opt --json"
+            " | jq -e 'length == 0'"
+        )
+
     with subtest("with-policy: retention and compression"):
         machine.succeed("systemctl start kopia-repository-with-policy.service")
         machine.succeed("systemctl start kopia-policy-with-policy.service")
@@ -356,7 +394,7 @@ in
             " kopia policy show /opt --json"
             " | jq -e '.compression.compressorName == \"zstd\"'"
         )
-        machine.succeed("systemctl start kopia-snapshot-with-policy.service")
+        machine.succeed("systemctl start kopia-snapshot-with-policy-default.service")
         machine.succeed(
             "${kopiaEnv "with-policy"}"
             " kopia snapshot list /opt --json | jq -e 'length == 1'"
