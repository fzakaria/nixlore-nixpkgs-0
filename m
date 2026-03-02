From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbit-manage: init module
Date: Mon, 02 Mar 2026 07:37:43 +0000
Message-ID: <495731.patch.f3d6ad49a2fc@nixpkgs.nixlore.dev>
In-Reply-To: <495731@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731/commits/f3d6ad49a2fc4d33391305d2d0d08786cb3a8d5c
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/torrent/qbit-manage.nix  | 442 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/qbit-manage.nix                   |  96 ++++
 pkgs/by-name/qb/qbit-manage/package.nix       |   2 +
 6 files changed, 544 insertions(+)
 create mode 100644 nixos/modules/services/torrent/qbit-manage.nix
 create mode 100644 nixos/tests/qbit-manage.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b606087ef9b4..bd759b7b1a75 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -120,6 +120,8 @@
 
 - [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter), a Prometheus exporter for AWS CloudWatch metrics. Available as [services.prometheus.exporters.yace](#opt-services.prometheus.exporters.yace.enable).
 
+- [qbit-manage](https://github.com/StuffAnThings/qbit_manage), a tool to help manage tedious tasks in qBittorrent and automate them. Available as [services.qbit-manage](#opt-services.qbit-manage.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e74de035e663..58b20346a9e5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1633,6 +1633,7 @@
   ./services/torrent/magnetico.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
+  ./services/torrent/qbit-manage.nix
   ./services/torrent/qbittorrent.nix
   ./services/torrent/qui.nix
   ./services/torrent/rqbit.nix
diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
new file mode 100644
index 000000000000..8e42477f2cac
--- /dev/null
+++ b/nixos/modules/services/torrent/qbit-manage.nix
@@ -0,0 +1,442 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.qbit-manage;
+  yaml = pkgs.formats.yaml { };
+  createYAMLConfig =
+    settings:
+    pkgs.runCommand "config.yml" { } ''
+      # Need to run sed to remove the quotes around !ENV values
+      # otherwise qbit-manage will not interpret them as environment variables
+      sed -E "s/'(!ENV) (.*)'/\1 \2/g" '${yaml.generate "tmp" settings}' > $out
+    '';
+  inherit (lib)
+    concatStringsSep
+    getExe
+    hasPrefix
+    literalExpression
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    optional
+    optionalString
+    ;
+  inherit (lib.types)
+    str
+    path
+    listOf
+    attrsOf
+    submodule
+    nullOr
+    either
+    port
+    addCheck
+    ints
+    bool
+    ;
+in
+{
+  options.services.qbit-manage = {
+    enable = mkEnableOption "qbit-manage";
+
+    package = mkPackageOption pkgs "qbit-manage" { };
+
+    user = mkOption {
+      type = str;
+      default = "qbit-manage";
+      description = "User account under which qbit-manage runs.";
+    };
+
+    group = mkOption {
+      type = str;
+      default = "qbit-manage";
+      description = "Group under which qbit-manage runs.";
+    };
+
+    environmentFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = "Path to an environment file to load environment variables from.";
+    };
+
+    settings = mkOption {
+      description = ''
+        qbit-manage configuration. Will be translated into YAML.
+        For environment variable support, use '!ENV VAR_NAME' as the value.
+        See <https://github.com/StuffAnThings/qbit_manage/wiki/Config-Setup> for more information.
+
+        Leave unset to configure without nix.
+      '';
+      default = null;
+      type = nullOr (submodule {
+        freeformType = yaml.type;
+        options = {
+          qbt = mkOption {
+            description = "This section defines your qBittorrent instance";
+            type = submodule {
+              options = {
+                host = mkOption {
+                  type = str;
+                  default = "localhost:${config.services.qbittorrent.webuiPort}";
+                  defaultText = "localhost:\${config.services.qbittorrent.webuiPort}";
+                  description = "IP address of your qBittorrent installation.";
+                };
+
+                user = mkOption {
+                  type = nullOr str;
+                  description = "The user name of your qBittorrent webUI.";
+                };
+
+                pass = mkOption {
+                  type = nullOr (addCheck str (p: hasPrefix "!ENV " p));
+                  description = "The password of your qBbittorrent webUI.";
+                };
+              };
+            };
+          };
+
+          directory = mkOption {
+            description = "This section defines the directories that qbit-manage will be looking into for various parts of the script.";
+            default = null;
+            type = nullOr (submodule {
+              options = {
+                root_dir = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Root downloads directory where you place all your downloads.
+                    Used to check for orphaned files, hard links, and unregistered torrents.
+                  '';
+                };
+
+                recycle_bin = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Path of the RecycleBin folder.
+                    All files in this folder will be cleaned up based on your recycle bin settings.
+                  '';
+                };
+
+                torrents_dir = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Path of the qBittorrent BT_backup directory.
+                  '';
+                };
+
+                orphaned_dir = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Path of the Orphaned Directory folder.
+                    All files in this folder will be cleaned up based on your orphaned data settings.
+                  '';
+                };
+              };
+            });
+          };
+
+          cat = mkOption {
+            description = "A mapping of categories and their associated paths.";
+            type = attrsOf str;
+            example = literalExpression ''
+              {
+                sonarr = "/downloads/completed/sonarr";
+                radaarr = "/downloads/completed/radaarr";
+              }
+            '';
+          };
+
+          tracker = mkOption {
+            description = "Tags based upon the tracker's URL.";
+            type = attrsOf (submodule {
+              options = {
+                tag = mkOption {
+                  type = either str (listOf str);
+                  description = "The tracker tag or additional list of tags.";
+                };
+
+                cat = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Set the category based on tracker URL.
+                    This category option takes priority over the category defined in cat.
+                  '';
+                };
+
+                notifiarr = mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    Set this to the notifiarr react name.
+                    This is used to add indexer reactions to the notifications sent by Notifiarr.
+                  '';
+                };
+              };
+            });
+          };
+        };
+      });
+    };
+
+    commands = mkOption {
+      description = ''
+        The commands that you want qbm to execute.
+        See <https://github.com/StuffAnThings/qbit_manage/wiki/Commands> for more information.
+      '';
+      default = { };
+      type = submodule {
+        options = {
+          schedule = mkOption {
+            type = nullOr ints.positive;
+            default = null;
+            description = "Schedule to run every x minutes. If not set it will only run once then exit.";
+          };
+
+          startupDelay = mkOption {
+            type = nullOr ints.positive;
+            default = null;
+            description = "Set delay in seconds on the first run of a schedule";
+          };
+
+          recheck = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to recheck paused torrents sorted by lowest size. Resume if Completed.";
+          };
+          catUpdate = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to update your categories.";
+          };
+          tagUpdate = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to update your tags and/or set seed goals/limit upload speed by tag.";
+          };
+          remUnregistered = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to remove unregistered torrents.";
+          };
+          tagTrackerError = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to tag torrents that do not have a working tracker.";
+          };
+          remOrphaned = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to remove orphaned files from your 'root_dir' directory that are not referenced by any torrents.";
+          };
+          tagNoHardLinks = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to tag torrents where the largest file does not have any hardlinks associated with any of the files outside of your qbit-manage root directory.";
+          };
+          shareLimits = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to control how torrent share limits are set depending on the priority of your grouping.";
+          };
+          skipCleanup = mkOption {
+            type = bool;
+            default = false;
+            description = "Whether to skip emptying the recycle Bin folder and Orphaned directory.";
+          };
+        };
+      };
+    };
+
+    webServer = mkOption {
+      description = "Web server configuration.";
+      default = { };
+      type = submodule {
+        options = {
+          enable = mkEnableOption "Enable the web server.";
+
+          port = mkOption {
+            type = port;
+            default = 8181;
+            description = "Port number for the web server.";
+          };
+
+          host = mkOption {
+            type = nullOr str;
+            default = null;
+            description = "Hostname for the web server.";
+          };
+
+          baseURL = mkOption {
+            type = nullOr str;
+            default = null;
+            description = "Base URL path for the web UI (e.g., '/qbit-manage').";
+          };
+
+          openFirewall = mkEnableOption "Open the firewall for webUI.";
+        };
+      };
+    };
+
+    extraArgs = mkOption {
+      type = listOf str;
+      default = [ ];
+      description = "Extra command line arguments to pass to qbit-manage.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          (cfg.settings == null)
+          || (
+            (!cfg.commands.remOrphaned) && (!cfg.commands.tagNoHardLinks) && (!cfg.commands.remUnregistered)
+          )
+          || (cfg.settings.directory != null && cfg.settings.directory.root_dir != null);
+        message = "services.qbit-manage.settings.directory.root_dir must be set when using remOrphaned, tagNoHardLinks or remUnregistered commands.";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = optional (
+      cfg.webServer.enable && cfg.webServer.openFirewall
+    ) cfg.webServer.port;
+
+    users = {
+      users = mkIf (cfg.user == "qbit-manage") {
+        qbit-manage = {
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
+      };
+
+      groups = mkIf (cfg.group == "qbit-manage") { qbit-manage = { }; };
+    };
+
+    systemd = {
+      services."qbit-manage" = {
+        description = "Tool to manage tasks for qBittorrent";
+        enable = true;
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        preStart = optionalString (cfg.settings != null) ''
+          install -D -m 600 '${createYAMLConfig cfg.settings}' "$STATE_DIRECTORY/config.yml"
+        '';
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          StateDirectory = "qbit-manage";
+          ExecStart =
+            let
+              webServerFlags =
+                if cfg.webServer.enable then
+                  [
+                    "--web-server"
+                    "--port ${toString cfg.webServer.port}"
+                  ]
+                  ++ optional (cfg.webServer.host != null) "--host ${cfg.webServer.host}"
+                  ++ optional (cfg.webServer.baseURL != null) "--base-url ${cfg.webServer.baseURL}"
+                else
+                  [ "--web-server=False" ];
+
+              commandFlags =
+                optional (cfg.commands.startupDelay != null) "--startup-delay ${toString cfg.commands.startupDelay}"
+                ++ optional (cfg.commands.schedule == null) "--run"
+                ++ optional (cfg.commands.schedule != null) "--schedule ${toString cfg.commands.schedule}"
+                ++ optional cfg.commands.recheck "--recheck"
+                ++ optional cfg.commands.catUpdate "--cat-update"
+                ++ optional cfg.commands.tagUpdate "--tag-update"
+                ++ optional cfg.commands.remUnregistered "--rem-unregistered"
+                ++ optional cfg.commands.tagTrackerError "--tag-tracker-error"
+                ++ optional cfg.commands.remOrphaned "--rem-orphaned"
+                ++ optional cfg.commands.tagNoHardLinks "--tag-nohardlinks"
+                ++ optional cfg.commands.shareLimits "--share-limits"
+                ++ optional cfg.commands.skipCleanup "--skip-cleanup";
+
+              flags = [
+                "--config-dir %S/qbit-manage"
+              ]
+              ++ webServerFlags
+              ++ commandFlags
+              ++ cfg.extraArgs;
+            in
+            "${getExe cfg.package} ${concatStringsSep " " flags}";
+
+          EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+          # Hardening
+          ProtectSystem = "full";
+          ProtectHome = true;
+          PrivateMounts = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          LockPersonality = true;
+          RestrictRealtime = true;
+          ProtectClock = true;
+          MemoryDenyWriteExecute = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_UNIX"
+          ];
+          SocketBindDeny = [
+            "ipv4:udp"
+            "ipv6:udp"
+          ];
+          CapabilityBoundingSet = [
+            "~CAP_BLOCK_SUSPEND"
+            "~CAP_BPF"
+            "~CAP_IPC_LOCK"
+            "~CAP_MKNOD"
+            "~CAP_NET_RAW"
+            "~CAP_PERFMON"
+            "~CAP_SYS_BOOT"
+            "~CAP_SYS_CHROOT"
+            "~CAP_SYS_MODULE"
+            "~CAP_SYS_NICE"
+            "~CAP_SYS_PACCT"
+            "~CAP_SYS_PTRACE"
+            "~CAP_SYS_TIME"
+            "~CAP_SYSLOG"
+            "~CAP_WAKE_ALARM"
+          ];
+          SystemCallFilter = [
+            "~@aio:EPERM"
+            "~@clock:EPERM"
+            "~@cpu-emulation:EPERM"
+            "~@debug:EPERM"
+            "~@keyring:EPERM"
+            "~@memlock:EPERM"
+            "~@module:EPERM"
+            "~@mount:EPERM"
+            "~@obsolete:EPERM"
+            "~@pkey:EPERM"
+            "~@raw-io:EPERM"
+            "~@reboot:EPERM"
+            "~@resources:EPERM"
+            "~@sandbox:EPERM"
+            "~@setuid:EPERM"
+            "~@swap:EPERM"
+            "~@sync:EPERM"
+            "~@timer:EPERM"
+          ];
+        };
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [
+    flyingpeakock
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 02ed0d9ed077..f8ea0cbfcfa7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1502,6 +1502,7 @@ in
   pulseaudio = discoverTests (import ./pulseaudio.nix);
   pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pykms = runTest ./pykms.nix;
+  qbit-manage = runTest ./qbit-manage.nix;
   qbittorrent = runTest ./qbittorrent.nix;
   qboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix;
   qemu-firmware = runTestOn [ "x86_64-linux" ] ./qemu-firmware.nix;
diff --git a/nixos/tests/qbit-manage.nix b/nixos/tests/qbit-manage.nix
new file mode 100644
index 000000000000..a2161e628ba9
--- /dev/null
+++ b/nixos/tests/qbit-manage.nix
@@ -0,0 +1,96 @@
+{ pkgs, ... }:
+let
+  webUIPort = 8888;
+in
+{
+  name = "qbit-manage";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      flyingpeakock
+    ];
+  };
+
+  nodes =
+    let
+      qbittorrent_port = 8181;
+      qbittorrent_user = "user";
+      environmentFile = pkgs.writeText "qbit-manage.env" ''
+        QBIT_PASS="adminadmin"
+      '';
+
+      qbittorrent = {
+        enable = true;
+        webuiPort = null;
+        serverConfig.Preferences.WebUI = {
+          Username = qbittorrent_user;
+          # Default password: adminadmin
+          Password_PBKDF2 = "@ByteArray(6DIf26VOpTCYbgNiO6DAFQ==:e6241eaAWGzRotQZvVA5/up9fj5wwSAThLgXI2lVMsYTu1StUgX9MgmElU3Sa/M8fs+zqwZv9URiUOObjqJGNw==)";
+          Port = qbittorrent_port;
+        };
+      };
+    in
+    {
+      simple = {
+        services = {
+          qbit-manage = {
+            enable = true;
+          };
+        };
+      };
+
+      declarative = {
+        services = {
+          inherit qbittorrent;
+          qbit-manage = {
+            enable = true;
+            inherit environmentFile;
+            extraArgs = [ "--skip-qb-version-check" ];
+
+            settings = {
+              qbt = {
+                host = "localhost:${toString qbittorrent_port}";
+                user = qbittorrent_user;
+                pass = "!ENV QBIT_PASS";
+              };
+              tracker = {
+                dummy.tag = "dummy";
+              };
+              cat.dummy = "/tmp";
+              directory.root_dir = "/tmp";
+            };
+
+            webServer = {
+              enable = true;
+              port = webUIPort;
+            };
+
+            commands = {
+              startupDelay = 5; # Allow time for qBittorrent to start
+              schedule = 30; # Needed for the webserver to keep running
+            };
+          };
+        };
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+
+      def checkConfigExists(machine):
+          machine.wait_for_unit("qbit-manage.service")
+          machine.wait_for_file("/var/lib/qbit-manage/config.yml")
+
+      with subtest("Check that config is created or copied when configured"):
+          checkConfigExists(simple)
+          checkConfigExists(declarative)
+
+      with subtest("Check that qbit-manage connects to qBittorrent"):
+          declarative.wait_for_console_text("Qbt Connection Successful")
+
+      with subtest("Check that web server is running when enabled"):
+          declarative.wait_for_open_port(${toString webUIPort})
+    '';
+}
diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
index 08b459ce87f2..94186235f679 100644
--- a/pkgs/by-name/qb/qbit-manage/package.nix
+++ b/pkgs/by-name/qb/qbit-manage/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   testers,
   nix-update-script,
+  nixosTests,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qbit-manage";
@@ -52,6 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         package = finalAttrs.finalPackage;
         command = "env HOME=$TMPDIR qbit-manage --version";
       };
+      testService = nixosTests.qbit-manage;
     };
   };
 
