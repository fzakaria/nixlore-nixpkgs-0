From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kvrocks: init
Date: Mon, 20 Apr 2026 06:29:40 +0000
Message-ID: <511659.patch.da5954999df7@nixpkgs.nixlore.dev>
In-Reply-To: <511659@nixpkgs.nixlore.dev>
References: <511659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511659/commits/da5954999df765879ec608ea93c037caa0a823d8
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/databases/kvrocks.nix  | 278 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/kvrocks.nix                       | 122 ++++++++
 pkgs/by-name/kv/kvrocks/package.nix           |   2 +
 6 files changed, 406 insertions(+)
 create mode 100644 nixos/modules/services/databases/kvrocks.nix
 create mode 100644 nixos/tests/kvrocks.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e30c213f0bc0..694669b33ab5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -80,6 +80,8 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+- [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ac8d63ca0b10..0178ac31edb1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -547,6 +547,7 @@
   ./services/databases/hbase-standalone.nix
   ./services/databases/influxdb2.nix
   ./services/databases/influxdb.nix
+  ./services/databases/kvrocks.nix
   ./services/databases/lldap.nix
   ./services/databases/memcached.nix
   ./services/databases/monetdb.nix
diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
new file mode 100644
index 000000000000..d6bb3a1361c5
--- /dev/null
+++ b/nixos/modules/services/databases/kvrocks.nix
@@ -0,0 +1,278 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.kvrocks;
+
+  format = pkgs.formats.keyValue {
+    # Emit list values as repeated keys (e.g. rename-command), matching MultiStringField.
+    listsAsDuplicateKeys = true;
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString = v: if lib.isBool v then lib.boolToYesNo v else toString v;
+    } " ";
+  };
+
+  defaultDir = "/var/lib/kvrocks";
+  dataDir = cfg.settings.dir;
+  isDefaultDir = dataDir == defaultDir;
+
+  # Defaults match upstream Config field defaults (config.cc).
+  workers = cfg.settings.workers or 8;
+  maxBackgroundJobs = cfg.settings."rocksdb.max_background_jobs" or 4;
+  maxclients = cfg.settings.maxclients or 10240;
+  maxOpenFiles = cfg.settings."rocksdb.max_open_files" or 8096;
+
+  # Thread inventory from server.cc ("Kvrocks threads list") + Server::Start:
+  #   always-on: main, workers, task-runner (1), server-cron, compact-check,
+  #              rocksdb background (bounded by max_background_jobs)
+  #   optional:  master-repl (+ ≤4 parallel fetch via std::async on full sync),
+  #              feed-slave per replica, slot-migrate (cluster)
+  alwaysOnThreads = 1 + workers + 1 + 1 + 1 + maxBackgroundJobs;
+  # 1 master-repl + 4 fetch + 1 slot-migrate + ~16 replicas + misc (jemalloc, …)
+  dynamicThreadMargin = 32;
+
+  # From Server::AdjustOpenFilesLimit:
+  #   max_files = maxclients + rocksdb.max_open_files + min_reserved_fds
+  #   min_reserved_fds = 128  (listen sockets, logs, persistence, misc)
+  openFilesReserved = 128;
+
+  hasUnixSocket = cfg.settings.unixsocket != "";
+  hasTcp = lib.length cfg.settings.bind > 0;
+  configFile = format.generate "kvrocks.conf" (
+    {
+      daemonize = "no";
+      supervised = "systemd";
+    }
+    // (builtins.removeAttrs cfg.settings [
+      "bind"
+      "unixsocket"
+    ])
+    // lib.optionalAttrs (hasTcp && !cfg.socketActivation) {
+      bind = lib.concatStringsSep " " cfg.settings.bind;
+    }
+    // lib.optionalAttrs hasUnixSocket {
+      unixsocket = cfg.settings.unixsocket;
+    }
+    // lib.optionalAttrs cfg.socketActivation {
+      socket-fd = 3;
+    }
+  );
+in
+{
+  meta.maintainers = pkgs.kvrocks.meta.maintainers;
+
+  options = {
+    services.kvrocks = {
+      enable = lib.mkEnableOption "the Kvrocks server";
+
+      package = lib.mkPackageOption pkgs "kvrocks" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "kvrocks";
+        description = "User account under which Kvrocks runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "kvrocks";
+        description = "Group under which Kvrocks runs.";
+      };
+
+      socketActivation = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Enable systemd socket activation for TCP.
+          Requires exactly one address in {option}`services.kvrocks.settings.bind`.
+        '';
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = format.type;
+
+          options = {
+            bind = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [
+                "127.0.0.1"
+                "::1"
+              ];
+              description = "The addresses to bind to.";
+            };
+
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 6666;
+              description = "Accept connections on the specified port.";
+            };
+
+            unixsocket = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              example = "/run/kvrocks/kvrocks.sock";
+              description = "Unix socket path.";
+            };
+
+            dir = lib.mkOption {
+              type = lib.types.str;
+              default = defaultDir;
+              description = "Directory for database files.";
+            };
+          };
+        };
+        default = { };
+        example = {
+          workers = 8;
+          maxclients = 10000;
+          rename-command = [
+            "KEYS \"\""
+            "FLUSHDB \"\""
+          ];
+        };
+        description = ''
+          Configuration for kvrocks.
+          See <https://github.com/apache/kvrocks/blob/unstable/kvrocks.conf> for supported options.
+
+          List values are emitted as repeated keys (for example `rename-command`),
+          except {option}`services.kvrocks.settings.bind` which is space-separated
+          on a single line.
+        '';
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open the firewall for the kvrocks port.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = hasTcp || hasUnixSocket;
+        message = "services.kvrocks: set settings.bind and/or settings.unixsocket.";
+      }
+      {
+        assertion = cfg.socketActivation -> builtins.length cfg.settings.bind == 1;
+        message = "services.kvrocks.socketActivation requires exactly one settings.bind address.";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.mkIf (cfg.openFirewall && hasTcp) [
+      cfg.settings.port
+    ];
+
+    systemd.tmpfiles.settings."10-kvrocks" = lib.mkIf (!isDefaultDir) {
+      ${dataDir}.d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0700";
+      };
+    };
+
+    systemd.sockets.kvrocks = lib.mkIf cfg.socketActivation {
+      description = "Kvrocks socket";
+      wantedBy = [ "sockets.target" ];
+      listenStreams =
+        let
+          addr = builtins.head cfg.settings.bind;
+          port = toString cfg.settings.port;
+          listenStream = if lib.hasInfix ":" addr then "[${addr}]:${port}" else "${addr}:${port}";
+        in
+        lib.singleton listenStream;
+      socketConfig = {
+        Accept = false;
+        SocketUser = cfg.user;
+        SocketGroup = cfg.group;
+      };
+    };
+
+    systemd.services.kvrocks = {
+      description = "Kvrocks - Distributed key value database";
+      documentation = [ "https://kvrocks.apache.org/" ];
+      wantedBy = lib.mkIf (!cfg.socketActivation) [ "multi-user.target" ];
+      after = [ "network.target" ] ++ lib.optionals cfg.socketActivation [ "kvrocks.socket" ];
+      requires = lib.optionals cfg.socketActivation [ "kvrocks.socket" ];
+
+      serviceConfig = {
+        Type = "notify";
+        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
+        Restart = "on-failure";
+        RestartSec = "10s";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = lib.mkIf isDefaultDir "kvrocks";
+        StateDirectoryMode = "0700";
+        RuntimeDirectory = "kvrocks";
+        RuntimeDirectoryMode = "0755";
+        BindPaths = lib.mkIf (!isDefaultDir) [ dataDir ];
+        LimitNPROC = lib.mkDefault (alwaysOnThreads + dynamicThreadMargin);
+        # When rocksdb.max_open_files is -1 (unlimited), fall back to a high limit.
+        LimitNOFILE = lib.mkDefault (
+          if maxOpenFiles < 0 then 1048576 else maxclients + maxOpenFiles + openFilesReserved
+        );
+        TimeoutSec = 300;
+        NonBlocking = lib.mkIf cfg.socketActivation true;
+        # Capabilities
+        CapabilityBoundingSet = "";
+        # Security
+        NoNewPrivileges = true;
+        # Sandboxing
+        TemporaryFileSystem = [ "/:ro" ];
+        BindReadOnlyPaths = [
+          builtins.storeDir
+          "/etc"
+        ];
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        PrivateMounts = true;
+        SocketBindDeny = [ "any" ];
+        SocketBindAllow = lib.optionals (hasTcp && !cfg.socketActivation) [
+          "tcp:${toString cfg.settings.port}"
+        ];
+        # System Call Filtering
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid";
+      };
+    };
+
+    users = {
+      users = lib.mkIf (cfg.user == "kvrocks") {
+        kvrocks = {
+          isSystemUser = true;
+          group = cfg.group;
+          description = "Kvrocks daemon user";
+        };
+      };
+      groups = lib.mkIf (cfg.group == "kvrocks") {
+        kvrocks = { };
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8a8b7850867b..8dec4c932ded 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -918,6 +918,7 @@ in
     inherit runTest;
     inherit (pkgs) lib;
   };
+  kvrocks = runTest ./kvrocks.nix;
   labgrid = runTest ./labgrid.nix;
   lact = runTest ./lact.nix;
   ladybird = runTest ./ladybird.nix;
diff --git a/nixos/tests/kvrocks.nix b/nixos/tests/kvrocks.nix
new file mode 100644
index 000000000000..4472baac4806
--- /dev/null
+++ b/nixos/tests/kvrocks.nix
@@ -0,0 +1,122 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "kvrocks";
+  meta.maintainers = with lib.maintainers; [ xyenon ];
+
+  nodes.machine = {
+    services.kvrocks = {
+      enable = true;
+      settings.log-level = "debug";
+    };
+
+    specialisation."nonDefaultDataDir".configuration = {
+      services.kvrocks.settings.dir = "/var/lib/kvrocks-custom";
+    };
+
+    specialisation."unixSocket".configuration = {
+      services.kvrocks.settings.bind = [ ];
+      services.kvrocks.settings.unixsocket = "/run/kvrocks/kvrocks.sock";
+    };
+
+    specialisation."tcpAndUnix".configuration = {
+      services.kvrocks.settings.unixsocket = "/run/kvrocks/kvrocks.sock";
+    };
+
+    specialisation."socketActivation".configuration = {
+      services.kvrocks = {
+        socketActivation = true;
+        settings.bind = [ "127.0.0.1" ];
+      };
+    };
+
+    specialisation."socketActivationAndUnix".configuration = {
+      services.kvrocks = {
+        socketActivation = true;
+        settings = {
+          bind = [ "127.0.0.1" ];
+          unixsocket = "/run/kvrocks/kvrocks.sock";
+        };
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.machine.services) kvrocks;
+      port = toString kvrocks.settings.port;
+      redisCliTcp = "${pkgs.redis}/bin/redis-cli -p ${port}";
+      unixsocket = "/run/kvrocks/kvrocks.sock";
+      redisCliUnix = "${pkgs.redis}/bin/redis-cli -s ${unixsocket}";
+      switchTo =
+        name:
+        "${nodes.machine.system.build.toplevel}/specialisation/${name}/bin/switch-to-configuration test";
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("kvrocks.service")
+      machine.wait_for_open_port(${port})
+      machine.succeed("${redisCliTcp} ping | grep PONG")
+
+      with subtest("Test normal usage"):
+        machine.succeed("${redisCliTcp} set k1 v1 | grep OK")
+        machine.succeed("${redisCliTcp} get k1 | grep v1")
+        machine.systemctl("restart kvrocks")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.succeed("${redisCliTcp} get k1 | grep v1")
+
+      with subtest("Test usage with non-default data directory"):
+        machine.succeed("${switchTo "nonDefaultDataDir"}")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.succeed("test -d /var/lib/kvrocks-custom")
+        machine.succeed("${redisCliTcp} set k2 v2 | grep OK")
+        machine.succeed("${redisCliTcp} get k2 | grep v2")
+        machine.systemctl("restart kvrocks")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.succeed("${redisCliTcp} get k2 | grep v2")
+
+      with subtest("Test usage with unix socket only"):
+        machine.succeed("${switchTo "unixSocket"}")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_file("${unixsocket}")
+        machine.succeed("${redisCliUnix} set k3 v3 | grep OK")
+        machine.succeed("${redisCliUnix} get k3 | grep v3")
+        machine.systemctl("restart kvrocks")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_file("${unixsocket}")
+        machine.succeed("${redisCliUnix} get k3 | grep v3")
+
+      with subtest("Test usage with TCP and unix socket"):
+        machine.succeed("${switchTo "tcpAndUnix"}")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.wait_for_file("${unixsocket}")
+        machine.succeed("${redisCliTcp} set k4 v4 | grep OK")
+        machine.succeed("${redisCliTcp} get k4 | grep v4")
+        machine.succeed("${redisCliUnix} get k4 | grep v4")
+
+      with subtest("Test usage with socket activation"):
+        machine.succeed("${switchTo "socketActivation"}")
+        machine.wait_for_unit("kvrocks.socket")
+        machine.wait_until_succeeds("${redisCliTcp} ping | grep PONG")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.succeed("${redisCliTcp} set k5 v5 | grep OK")
+        machine.succeed("${redisCliTcp} get k5 | grep v5")
+
+      with subtest("Test usage with socket activation and unix socket"):
+        machine.succeed("${switchTo "socketActivationAndUnix"}")
+        machine.wait_for_unit("kvrocks.socket")
+        machine.wait_until_succeeds("${redisCliTcp} ping | grep PONG")
+        machine.wait_for_unit("kvrocks.service")
+        machine.wait_for_open_port(${port})
+        machine.wait_for_file("${unixsocket}")
+        machine.succeed("${redisCliTcp} set k6 v6 | grep OK")
+        machine.succeed("${redisCliTcp} get k6 | grep v6")
+        machine.succeed("${redisCliUnix} get k6 | grep v6")
+    '';
+}
diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index f11e69b5fb21..70740f1b2ec7 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  nixosTests,
 
   # keep-sorted start
   cmake,
@@ -343,6 +344,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     hook = callPackage ./hook.nix { kvrocks = finalAttrs.finalPackage; };
     tests = {
+      inherit (nixosTests) kvrocks;
       hook = callPackage ./hook-test.nix { kvrocks = finalAttrs.finalPackage; };
     };
   };
