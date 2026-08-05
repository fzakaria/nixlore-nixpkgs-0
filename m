From: "Albert Larsan" <albertlarsan@albertlarsan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kener: init module
Date: Wed, 05 Aug 2026 11:45:13 +0000
Message-ID: <549506.patch.dd959a04269a@nixpkgs.nixlore.dev>
In-Reply-To: <549506@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506/commits/dd959a04269a5e34d8585337da8491b53e6af285
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/monitoring/kener.nix   | 156 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/kener.nix                         |  27 +++
 pkgs/by-name/ke/kener/package.nix             |   3 +
 6 files changed, 190 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/kener.nix
 create mode 100644 nixos/tests/kener.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fafd7c8af491..92dfc98cc55d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -70,6 +70,8 @@
 
 - [Solaar](https://github.com/pwr-Solaar/Solaar), a program to control logitech devices.
 
+- [Kener](https://kener.ing), a modern, open-source status page application built with Node.js. Available as [services.kener](#opt-services.kener.enable).
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d981c49c7813..8fc54950d051 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1066,6 +1066,7 @@
   ./services/monitoring/incron.nix
   ./services/monitoring/kapacitor.nix
   ./services/monitoring/karma.nix
+  ./services/monitoring/kener.nix
   ./services/monitoring/kthxbye.nix
   ./services/monitoring/librenms.nix
   ./services/monitoring/loki.nix
diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
new file mode 100644
index 000000000000..fcd8480b7b8f
--- /dev/null
+++ b/nixos/modules/services/monitoring/kener.nix
@@ -0,0 +1,156 @@
+{
+  config,
+  options,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.kener;
+  opt = options.services.kener;
+  isRedisUnixSocket = lib.hasPrefix "/" cfg.redis.host;
+in
+{
+
+  meta.maintainers = [ lib.maintainers.albertlarsan68 ];
+
+  options = {
+    services.kener = {
+      enable = lib.mkEnableOption "Kener, this assumes a reverse proxy to be set";
+
+      package = lib.mkPackageOption pkgs "kener" { };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.path;
+        default = null;
+        description = "Environment file, to put KENER_SECRET_KEY and other sensible values.";
+      };
+
+      redis = {
+        createLocally = lib.mkOption {
+          description = ''
+            Whether to configure a local Redis server for Kener.
+            The connection is performed via Unix sockets by default,
+            but that can be changed by disabling this option and
+            configuring {option}`${opt.redis.host}` and {option}`${opt.redis.port}`.
+          '';
+          type = lib.types.bool;
+          default = true;
+        };
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = config.services.redis.servers.kener.unixSocket;
+          defaultText = lib.literalExpression "config.services.redis.servers.kener.unixSocket";
+          description = "The host that redis will listen on.";
+        };
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 0;
+          description = "The port that redis will listen on. Set to zero to disable TCP.";
+        };
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule { freeformType = with lib.types; attrsOf str; };
+        default = { };
+        example = {
+          PORT = "4000";
+          NODE_EXTRA_CA_CERTS = lib.literalExpression "config.security.pki.caBundle";
+        };
+        description = ''
+          Additional configuration for Kener, see
+          <https://kener.ing/docs/v4/setup/environment-variables>
+          for supported values.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (
+          config.services.kener.redis.createLocally
+          -> (config.services.kener.redis.host == config.services.redis.servers.kener.unixSocket)
+        );
+        message = "createLocally should only be used with the local unix socket";
+      }
+    ];
+
+    services.redis.servers = lib.mkIf cfg.redis.createLocally {
+      kener = {
+        enable = true;
+        port = cfg.redis.port;
+        bind = lib.mkIf (!isRedisUnixSocket) cfg.redis.host;
+      };
+    };
+
+    services.kener.settings =
+      let
+        redisEnv =
+          if isRedisUnixSocket then
+            { REDIS_URL = "unix://${cfg.redis.host}"; }
+          else
+            {
+              REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
+            };
+      in
+      redisEnv
+      // {
+        NODE_ENV = lib.mkDefault "production";
+        DATABASE_URL = lib.mkDefault "sqlite:///var/lib/kener/kener.sqlite.db";
+        HOST = lib.mkDefault "127.0.0.1";
+        PORT = lib.mkDefault "3001";
+      };
+
+    systemd.services.kener = {
+      description = "Kener";
+      after = [ "network.target" ] ++ lib.optional cfg.redis.createLocally "redis-kener.service";
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+      path = with pkgs; [ unixtools.ping ];
+      serviceConfig = {
+        Type = "simple";
+        StateDirectory = "kener";
+        StateDirectoryMode = "750";
+        DynamicUser = true;
+        ExecStart = "${cfg.package}/bin/kener-server";
+        Restart = "on-failure";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # enabling it breaks execution
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 27;
+        SupplementaryGroups = lib.mkIf (cfg.redis.createLocally && isRedisUnixSocket) [
+          config.services.redis.servers.kener.group
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..68ed2728c10d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -895,6 +895,7 @@ in
   kea = runTest ./kea.nix;
   keepalived = discoverTests (import ./keepalived.nix);
   keepassxc = runTest ./keepassxc.nix;
+  kener = runTest ./kener.nix;
   kerberos = handleTest ./kerberos/default.nix { };
   kernel-generic = handleTest ./kernel-generic { };
   kernel-latest-ath-user-regd = runTest ./kernel-latest-ath-user-regd.nix;
diff --git a/nixos/tests/kener.nix b/nixos/tests/kener.nix
new file mode 100644
index 000000000000..1fd06d4e7f92
--- /dev/null
+++ b/nixos/tests/kener.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+
+{
+  name = "kener";
+  meta.maintainers = with lib.maintainers; [ albertlarsan68 ];
+
+  containers.machine =
+    { pkgs, ... }:
+    {
+      services.kener = {
+        enable = true;
+        environmentFile = pkgs.writeText "kener-env" ''
+          KENER_SECRET_KEY=kener_secret_key_do_not_use
+        '';
+        settings = {
+          ORIGIN = "http://localhost:3001";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("kener.service")
+    machine.wait_for_open_port(3001)
+    machine.wait_until_succeeds("curl --fail http://localhost:3001/healthcheck?strict=1")
+  '';
+}
diff --git a/pkgs/by-name/ke/kener/package.nix b/pkgs/by-name/ke/kener/package.nix
index 4a7f2bd83b8f..41383b5ed7c6 100644
--- a/pkgs/by-name/ke/kener/package.nix
+++ b/pkgs/by-name/ke/kener/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  nixosTests,
   nodejs,
 }:
 
@@ -36,6 +37,8 @@ buildNpmPackage (finalAttrs: {
     ln -s $out/lib/kener $out/lib/node_modules/kener
   '';
 
+  passthru.tests.kener = nixosTests.kener;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
