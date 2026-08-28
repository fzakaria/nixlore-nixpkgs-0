From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yopass: init service
Date: Fri, 28 Aug 2026 03:54:33 +0000
Message-ID: <557242.patch.9fa3149cdf99@nixpkgs.nixlore.dev>
In-Reply-To: <557242@nixpkgs.nixlore.dev>
References: <557242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557242/commits/9fa3149cdf99f3e3fe9f8ab9d490e77a141cc666
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a module for running yopass, a service for sharing one-time
end-to-end encrypted secrets, on NixOS.

yopass-server is configured purely through environment variables, so
the module exposes them through a single freeform `settings` option
keyed by the upstream variable name instead of mirroring each flag as
a typed option.

Assisted-by: Claude Sonnet 5 / Fable 5
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/yopass.nix    | 159 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/yopass.nix               |  74 ++++++++
 pkgs/by-name/yo/yopass/package.nix            |   3 +
 6 files changed, 240 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/yopass.nix
 create mode 100644 nixos/tests/web-apps/yopass.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..e216d7d76c4e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -79,6 +79,8 @@
 
 - [devenv](https://devenv.sh/), fast, declarative, reproducible and composable developer environments. Available as [programs.devenv](#opt-programs.devenv.enable).
 
+- [Yopass](https://yopass.se/), a secure way to share secrets, passwords and files. Available as [services.yopass](#opt-services.yopass.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..d3ca0d13e76a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1897,6 +1897,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/yopass.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
diff --git a/nixos/modules/services/web-apps/yopass.nix b/nixos/modules/services/web-apps/yopass.nix
new file mode 100644
index 000000000000..988b36abc1b8
--- /dev/null
+++ b/nixos/modules/services/web-apps/yopass.nix
@@ -0,0 +1,159 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.yopass;
+
+  stateDirectory = "/var/lib/yopass";
+
+  # yopass-server has no config file: every flag is read from an
+  # environment variable of the same name (upstream
+  # docs/server-options.md). List-valued flags such as TRUSTED_PROXIES
+  # are parsed as comma-separated strings.
+  toEnvValue =
+    v:
+    if lib.isBool v then
+      lib.boolToString v
+    else if lib.isList v then
+      lib.concatMapStringsSep "," toString v
+    else
+      toString v;
+in
+{
+  options.services.yopass = {
+    enable = lib.mkEnableOption "Yopass, a secure way to share secrets and files";
+
+    package = lib.mkPackageOption pkgs "yopass" { };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/yopass";
+      description = ''
+        Path to a file in systemd `EnvironmentFile` format, for
+        settings that shouldn't land in the Nix store: `API_TOKEN`,
+        `WEBHOOK_SECRET`, `LICENSE_KEY`, `OIDC_CLIENT_SECRET`,
+        `OIDC_SESSION_KEY`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          bool
+          int
+          str
+          (listOf str)
+        ]);
+      default = { };
+      example = {
+        PORT = 8080;
+        DATABASE = "redis";
+        REDIS = "redis://127.0.0.1:6379/0";
+        MAX_FILE_SIZE = "10MB";
+        TRUSTED_PROXIES = [
+          "192.168.1.0/24"
+          "10.0.0.0/8"
+        ];
+      };
+      description = ''
+        yopass-server settings, passed as environment variables. Every
+        flag in [the upstream documentation](https://github.com/jhaals/yopass/blob/master/docs/server-options.md)
+        has an environment variable form (`--oidc-issuer` is
+        `OIDC_ISSUER`); use that name as the attribute. Booleans become
+        `true`/`false`, numbers are stringified and lists are joined
+        with commas. Anything left unset keeps yopass-server's own
+        default, except that the module binds `ADDRESS` to `127.0.0.1`
+        (expecting a reverse proxy in front) and points
+        `FILE_STORE_PATH` at `/var/lib/yopass/files` so uploads survive
+        restarts; both can be overridden here.
+
+        A `FILE_STORE_PATH` outside `/var/lib/yopass` is allow-listed
+        for writing automatically, but it must already exist and be
+        writable by the service, which runs as a dynamic user.
+
+        The module doesn't own the storage backend. With `DATABASE =
+        "redis"` pointing at a local `services.redis.servers.<name>`,
+        add `systemd.services.yopass.after = [ "redis-<name>.service" ];`
+        yourself to avoid a startup race; the memcached unit name is
+        fixed, so that ordering is handled for you.
+
+        Secrets belong in {option}`services.yopass.environmentFile`
+        rather than here, since this ends up in the Nix store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.yopass.settings = {
+      ADDRESS = lib.mkDefault "127.0.0.1";
+      # Upstream defaults to /tmp/yopass-files, which lands on the unit's
+      # PrivateTmp and is wiped on every restart.
+      FILE_STORE_PATH = lib.mkDefault "${stateDirectory}/files";
+    };
+
+    systemd.services.yopass = {
+      description = "Yopass - Share secrets securely";
+      documentation = [ "https://github.com/jhaals/yopass" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optional ((cfg.settings.DATABASE or "memcached") == "memcached") "memcached.service";
+
+      environment = lib.mapAttrs (_: toEnvValue) cfg.settings;
+
+      serviceConfig = {
+        ExecStart = lib.getExe' cfg.package "yopass-server";
+        DynamicUser = true;
+        Restart = "on-failure";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        StateDirectory = baseNameOf stateDirectory;
+        # StateDirectory is writable already; anything else needs
+        # allow-listing under ProtectSystem=strict.
+        ReadWritePaths = lib.optional (
+          !lib.hasPrefix "${stateDirectory}/" cfg.settings.FILE_STORE_PATH
+        ) cfg.settings.FILE_STORE_PATH;
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @setuid @keyring"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ fraggerfox ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..5878c8d144b2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2054,6 +2054,7 @@ in
     inherit lib runTest;
   };
   yggdrasil = runTest ./yggdrasil.nix;
+  yopass = import ./web-apps/yopass.nix { inherit pkgs runTest; };
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zapret2 = runTest ./zapret2.nix;
diff --git a/nixos/tests/web-apps/yopass.nix b/nixos/tests/web-apps/yopass.nix
new file mode 100644
index 000000000000..2e049e2e4689
--- /dev/null
+++ b/nixos/tests/web-apps/yopass.nix
@@ -0,0 +1,74 @@
+{
+  runTest,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (pkgs) lib;
+  yopassCli = lib.getExe pkgs.yopass;
+
+  yopassTest =
+    { name, backend }:
+    runTest {
+      name = "yopass-${name}";
+      meta.maintainers = with lib.maintainers; [ fraggerfox ];
+
+      nodes.machine =
+        { ... }:
+        {
+          services.memcached.enable = backend == "memcached";
+          services.redis.servers.yopass = lib.mkIf (backend == "redis") {
+            enable = true;
+            # Named instances default to port 0 (Unix socket only); yopass
+            # connects over TCP via a redis:// URL, so this needs enabling.
+            port = 6379;
+          };
+
+          services.yopass = {
+            enable = true;
+            settings.DATABASE = backend;
+            # "localhost" resolves to the IPv6 loopback first in this VM,
+            # but services.redis.servers binds 127.0.0.1 (IPv4) only by
+            # default; point at it explicitly rather than fight DNS order.
+            settings.REDIS = lib.mkIf (backend == "redis") "redis://127.0.0.1:6379/0";
+          };
+
+          # The module can't infer this itself (see the settings
+          # description) since it doesn't own the backend -- wire it here,
+          # where the actual unit name (for this *named* redis instance)
+          # is known, to avoid a startup race.
+          systemd.services.yopass.after = lib.mkIf (backend == "redis") [ "redis-yopass.service" ];
+          systemd.services.yopass.requires = lib.mkIf (backend == "redis") [ "redis-yopass.service" ];
+        };
+
+      testScript = ''
+        start_all()
+        machine.wait_for_unit("yopass.service")
+        machine.wait_for_open_port(1337)
+        machine.succeed("curl --fail http://localhost:1337 | grep -qi yopass")
+
+        # Round-trip a secret through the real yopass CLI (ships in the
+        # same package as yopass-server), exercising create + retrieve
+        # against the running server rather than guessing the HTTP API.
+        link = machine.succeed(
+            "printf 'hello from the nixos test' |"
+            " ${yopassCli} --api http://localhost:1337 --url http://localhost:1337"
+        ).strip()
+        machine.succeed(
+            "${yopassCli} --api http://localhost:1337 --url http://localhost:1337"
+            f" --decrypt '{link}' | grep -q 'hello from the nixos test'"
+        )
+      '';
+    };
+in
+{
+  memcached = yopassTest {
+    name = "memcached";
+    backend = "memcached";
+  };
+  redis = yopassTest {
+    name = "redis";
+    backend = "redis";
+  };
+}
diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
index c443a006fc1c..7ebac527f019 100644
--- a/pkgs/by-name/yo/yopass/package.nix
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   lib,
+  nixosTests,
 }:
 let
   version = "14.9.0";
@@ -41,6 +42,8 @@ buildGoModule (finalAttrs: {
       --add-flags "--asset-path ${website}"
   '';
 
+  passthru.tests = nixosTests.yopass;
+
   meta = {
     description = "Secure sharing of secrets, passwords and files";
     homepage = "https://github.com/jhaals/yopass";
