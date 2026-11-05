From: "DeltaCalcium" <git@deltacalcium.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ghostfolio: init
Date: Thu, 05 Nov 2026 03:19:57 +0000
Message-ID: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <583440@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440/commits/60ddd7d4ebe4c8a9389ebf5d60e7e552d579c67a
X-GitHub-Login: DeltaCalcium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/ghostfolio.nix  | 209 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/ghostfolio.nix                    |  27 +++
 pkgs/by-name/gh/ghostfolio/package.nix        |   5 +
 6 files changed, 247 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/ghostfolio.nix
 create mode 100644 nixos/tests/ghostfolio.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..0e9be7883539 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -51,6 +51,10 @@
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
+- [Ghostfolio](https://github.com/ghostfolio/ghostfolio), an open source wealth
+  management software. Available as
+  [services.ghostfolio](#opt-services.ghostfolio.enable).
+
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..40968a25ec5d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1738,6 +1738,7 @@
   ./services/web-apps/gancio.nix
   ./services/web-apps/geoserver.nix
   ./services/web-apps/gerrit.nix
+  ./services/web-apps/ghostfolio.nix
   ./services/web-apps/glance.nix
   ./services/web-apps/glitchtip.nix
   ./services/web-apps/go-httpbin.nix
diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
new file mode 100644
index 000000000000..1067c155f77f
--- /dev/null
+++ b/nixos/modules/services/web-apps/ghostfolio.nix
@@ -0,0 +1,209 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.ghostfolio;
+
+  environmentValue =
+    value:
+    if lib.isList value then
+      builtins.toJSON value
+    else if lib.isBool value then
+      lib.boolToString value
+    else
+      toString value;
+in
+{
+  options.services.ghostfolio = {
+    enable = lib.mkEnableOption "Ghostfolio";
+
+    package = lib.mkPackageOption pkgs "ghostfolio" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the Ghostfolio port in the firewall.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            bool
+            int
+            str
+            (listOf str)
+          ]);
+
+        options = {
+          HOST = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            description = "Address on which Ghostfolio listens.";
+          };
+
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3333;
+            description = "Port on which Ghostfolio listens.";
+          };
+
+          ROOT_URL = lib.mkOption {
+            type = lib.types.str;
+            default = "http://localhost:${toString cfg.settings.PORT}";
+            defaultText = lib.literalExpression ''"http://localhost:''${toString config.services.ghostfolio.settings.PORT}"'';
+            description = ''
+              The public URL of the Ghostfolio instance.
+              Set this explicitly when deploying behind a reverse proxy.
+            '';
+          };
+
+          DATABASE_URL = lib.mkOption {
+            type = lib.types.str;
+            default = "postgresql://ghostfolio@localhost/ghostfolio?host=/run/postgresql";
+            description = "The database connection URL.";
+          };
+
+          REDIS_HOST = lib.mkOption {
+            type = lib.types.str;
+            default = "localhost";
+            description = "Redis server address.";
+          };
+
+          REDIS_PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 6379;
+            description = "Redis server port.";
+          };
+        };
+      };
+      default = { };
+      example = {
+        ROOT_URL = "https://ghostfolio.example.com";
+        ENABLE_FEATURE_AUTH_TOKEN = true;
+      };
+      description = ''
+        Ghostfolio configuration as environment variables.
+
+        See <https://github.com/ghostfolio/ghostfolio#self-hosting> for the
+        available options. Sensitive values should be supplied with
+        {option}`services.ghostfolio.environmentFiles` instead.
+
+        Set `ROOT_URL` explicitly when deploying behind a reverse proxy.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = with lib.types; listOf path;
+      default = [ ];
+      example = [ "/run/secrets/ghostfolio.env" ];
+      description = ''
+        Environment files passed to Ghostfolio. This is the recommended way
+        to provide secrets such as `JWT_SECRET_KEY` and `ACCESS_TOKEN_SALT` as the file is not added to the Nix store.
+      '';
+    };
+
+    database = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to enable and configure a local PostgreSQL database.";
+      };
+    };
+
+    redis = {
+      createLocally = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to enable and configure a local Redis server.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.PORT ];
+
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ "ghostfolio" ];
+      ensureUsers = [
+        {
+          name = "ghostfolio";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    services.redis.servers.ghostfolio = lib.mkIf cfg.redis.createLocally {
+      enable = true;
+      bind = "localhost";
+      port = cfg.settings.REDIS_PORT;
+    };
+
+    systemd.services.ghostfolio = {
+      description = "Ghostfolio wealth management software";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target"
+      ++ lib.optional cfg.redis.createLocally "redis-ghostfolio.service";
+      requires =
+        lib.optional cfg.database.createLocally "postgresql.target"
+        ++ lib.optional cfg.redis.createLocally "redis-ghostfolio.service";
+
+      environment = lib.mapAttrs (_: environmentValue) cfg.settings;
+
+      serviceConfig = {
+        ExecStartPre = lib.getExe' cfg.package "ghostfolio-migrate";
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFiles;
+        DynamicUser = true;
+        PrivateTmp = true;
+        Restart = "always";
+        UMask = "0077";
+
+        # Hardening
+        MemoryDenyWriteExecute = false; # Required by V8 JIT
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@pkey"
+        ];
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ DeltaCalcium ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..5afceff83102 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -740,6 +740,7 @@ in
   gerrit = runTest ./gerrit.nix;
   getaddrinfo = runTest ./getaddrinfo.nix;
   geth = runTest ./geth.nix;
+  ghostfolio = runTest ./ghostfolio.nix;
   ghostunnel = runTest ./ghostunnel.nix;
   ghostunnel-modular = runTest ./ghostunnel-modular.nix;
   git-pages-modular = runTest ./git-pages.nix;
diff --git a/nixos/tests/ghostfolio.nix b/nixos/tests/ghostfolio.nix
new file mode 100644
index 000000000000..22ce6ca987e1
--- /dev/null
+++ b/nixos/tests/ghostfolio.nix
@@ -0,0 +1,27 @@
+{ pkgs, ... }:
+{
+  name = "ghostfolio";
+
+  containers.machine = {
+    services.ghostfolio = {
+      enable = true;
+      environmentFiles = [
+        (pkgs.writeText "ghostfolio-test.env" ''
+          JWT_SECRET_KEY=test-jwt-secret
+          ACCESS_TOKEN_SALT=test-access-token-salt
+        '')
+      ];
+    };
+  };
+
+  testScript =
+    { containers, ... }:
+    let
+      port = containers.machine.services.ghostfolio.settings.PORT;
+    in
+    ''
+      machine.wait_for_unit("ghostfolio.service")
+      machine.wait_for_open_port(${toString port})
+      machine.succeed("curl --fail http://127.0.0.1:${toString port}/api/v1/health")
+    '';
+}
diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index d2ff58719006..0c82bd72e085 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -8,6 +8,7 @@
   prisma_7,
   prisma-engines_7,
   runtimeShell,
+  nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -119,6 +120,10 @@ buildNpmPackage (finalAttrs: {
       "$apiModules"/.{bin,cache} \
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) ghostfolio;
+  };
+
   meta = {
     description = "Open Source Wealth Management Software";
     homepage = "https://github.com/ghostfolio/ghostfolio";
