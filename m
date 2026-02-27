From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/kvrocks: init
Date: Fri, 27 Feb 2026 03:44:49 +0000
Message-ID: <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
In-Reply-To: <494568@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568/commits/04c03c79edbb30f7f5e4b69cfb75de5170e80ea0
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/databases/kvrocks.nix  | 158 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/kvrocks.nix                       |  22 +++
 pkgs/by-name/kv/kvrocks/package.nix           |   2 +
 6 files changed, 186 insertions(+)
 create mode 100644 nixos/modules/services/databases/kvrocks.nix
 create mode 100644 nixos/tests/kvrocks.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 576f3c6db4c4..1e68f91db593 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -114,6 +114,8 @@
 
 - [whois](https://packages.qa.debian.org/w/whois.html), an intelligent WHOIS client. Available as `programs.whois`.
 
+- [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb773e97f7ef..6c0b22cb4a7d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -535,6 +535,7 @@
   ./services/databases/hbase-standalone.nix
   ./services/databases/influxdb2.nix
   ./services/databases/influxdb.nix
+  ./services/databases/kvrocks.nix
   ./services/databases/lldap.nix
   ./services/databases/memcached.nix
   ./services/databases/monetdb.nix
diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
new file mode 100644
index 000000000000..450ba2fa22a6
--- /dev/null
+++ b/nixos/modules/services/databases/kvrocks.nix
@@ -0,0 +1,158 @@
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
+    mkKeyValue =
+      let
+        mkValueString = v: if lib.isBool v then lib.boolToYesNo v else toString v;
+      in
+      k: v:
+      if lib.isList v then
+        lib.concatMapStringsSep "\n" (item: "${k} ${mkValueString item}") v
+      else
+        "${k} ${mkValueString v}";
+  };
+
+  configFile = format.generate "kvrocks.conf" (
+    cfg.settings
+    // {
+      daemonize = "no";
+      supervised = "systemd";
+    }
+  );
+in
+{
+  meta.maintainers = pkgs.kvrocks.meta.maintainers;
+
+  options = {
+    services.kvrocks = {
+      enable = lib.mkEnableOption "Kvrocks server";
+
+      package = lib.mkPackageOption pkgs "kvrocks" { };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "kvrocks";
+        description = "User account under which kvrocks runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "kvrocks";
+        description = "Group under which kvrocks runs.";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = format.type;
+
+          options = {
+            bind = lib.mkOption {
+              type = lib.types.str;
+              default = "127.0.0.1 ::1";
+              description = "The address to bind to.";
+            };
+
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 6666;
+              description = "Accept connections on the specified port.";
+            };
+
+            dir = lib.mkOption {
+              type = lib.types.str;
+              default = "/var/lib/kvrocks";
+              description = "The DB will be written inside this directory.";
+            };
+          };
+        };
+        default = { };
+        description = ''
+          Configuration for kvrocks.
+          See <https://github.com/apache/kvrocks/blob/unstable/kvrocks.conf> for supported options.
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
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
+
+    systemd.services.kvrocks = {
+      description = "Kvrocks - Distributed key value database";
+      documentation = [ "https://kvrocks.apache.org/" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        Type = "notify";
+        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
+        Restart = "on-failure";
+        RestartSec = "10s";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "kvrocks";
+        RuntimeDirectory = "kvrocks";
+        LimitNOFILE = 100000;
+        LimitNPROC = 4096;
+        TimeoutSec = 300;
+        # Capabilities
+        CapabilityBoundingSet = "";
+        # Security
+        NoNewPrivileges = true;
+        # Sandboxing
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
index 5dc1b20b0293..9c899a8d79b0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -844,6 +844,7 @@ in
     inherit runTest;
     inherit (pkgs) lib;
   };
+  kvrocks = runTest ./kvrocks.nix;
   labgrid = runTest ./labgrid.nix;
   lact = runTest ./lact.nix;
   ladybird = runTest ./ladybird.nix;
diff --git a/nixos/tests/kvrocks.nix b/nixos/tests/kvrocks.nix
new file mode 100644
index 000000000000..dffac51b4e6c
--- /dev/null
+++ b/nixos/tests/kvrocks.nix
@@ -0,0 +1,22 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "kvrocks";
+  meta.maintainers = with lib.maintainers; [ xyenon ];
+
+  nodes.machine = {
+    services.kvrocks.enable = true;
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      inherit (nodes.machine.services) kvrocks;
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("kvrocks")
+      machine.wait_for_open_port(${toString kvrocks.settings.port})
+      machine.succeed("${pkgs.redis}/bin/redis-cli -p ${toString kvrocks.settings.port} ping | grep PONG")
+    '';
+}
diff --git a/pkgs/by-name/kv/kvrocks/package.nix b/pkgs/by-name/kv/kvrocks/package.nix
index 78b4cfda0f74..43f524ae870c 100644
--- a/pkgs/by-name/kv/kvrocks/package.nix
+++ b/pkgs/by-name/kv/kvrocks/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nixosTests,
 
   # keep-sorted start
   cmake,
@@ -323,6 +324,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     hook = callPackage ./hook.nix { kvrocks = finalAttrs.finalPackage; };
     tests = {
+      inherit (nixosTests) kvrocks;
       hook = callPackage ./hook-test.nix { kvrocks = finalAttrs.finalPackage; };
     };
   };
