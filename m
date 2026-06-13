From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bookorbit: init module
Date: Sat, 13 Jun 2026 13:43:42 +0000
Message-ID: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
In-Reply-To: <531375@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375/commits/26f949b7086315cebd45aa9ddb718c0e4d7901ec
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/bookorbit.nix | 237 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/bookorbit.nix            |  21 ++
 pkgs/by-name/bo/bookorbit/package.nix         |   9 +-
 5 files changed, 268 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/bookorbit.nix
 create mode 100644 nixos/tests/web-apps/bookorbit.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..7a7aa6049f94 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1637,6 +1637,7 @@
   ./services/web-apps/bentopdf.nix
   ./services/web-apps/bluemap.nix
   ./services/web-apps/bluesky-pds.nix
+  ./services/web-apps/bookorbit.nix
   ./services/web-apps/bookstack.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
new file mode 100644
index 000000000000..04598598dc9c
--- /dev/null
+++ b/nixos/modules/services/web-apps/bookorbit.nix
@@ -0,0 +1,237 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.bookorbit;
+
+  inherit (lib)
+    getExe
+    getExe'
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  postgresqlPackage = config.services.postgresql.package;
+
+  environment = lib.mapAttrsToList (k: v: "${k}=${if builtins.isInt v then toString v else v}") (
+    lib.filterAttrs (_: v: v != null) cfg.environment
+  );
+in
+{
+  options.services.bookorbit = {
+    enable = mkEnableOption "BookOrbit";
+
+    package = mkPackageOption pkgs "bookorbit" { };
+
+    user = mkOption {
+      type = types.str;
+      default = "bookorbit";
+      description = "User account under which BookOrbit runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "bookorbit";
+      description = "Group under which BookOrbit runs.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open the appropriate ports in the firewall for BookOrbit.";
+    };
+
+    createDatabaseLocally = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Create the database locally.";
+    };
+
+    environment = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf types.str;
+        options = {
+          APP_DATA_PATH = mkOption {
+            type = types.str;
+            default = "/var/lib/bookorbit";
+            description = "Data storage directory.";
+          };
+          PORT = mkOption {
+            type = types.port;
+            default = 3000;
+            description = "TCP port for the BookOrbit server.";
+          };
+          DATABASE_URL = mkOption {
+            type = types.str;
+            default =
+              if cfg.createDatabaseLocally then
+                "postgresql:///bookorbit?host=/run/postgresql&user=bookorbit"
+              else
+                "";
+            defaultText = lib.literalExpression "if cfg.createDatabaseLocally then \"postgresql:///bookorbit?host=/run/postgresql&user=bookorbit\" else \"\"";
+            description = "The URL of the postgresql database.";
+          };
+        };
+      };
+      default = { };
+      example = {
+        APP_URL = "https://bookorbit.example.com";
+        JWT_SECRET = "change-me";
+        SETUP_BOOTSTRAP_TOKEN = "change-me";
+      };
+      description = ''
+        Environment variables to pass to the BookOrbit service.
+        See <https://bookorbit.app/installation.html#configuration> for available options.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      example = "/run/secrets/bookorbit";
+      default = null;
+      description = ''
+        Path of a file with extra environment variables to be loaded from disk.
+        This file is not added to the nix store, so it can be used to pass secrets to BookOrbit.
+        See <https://bookorbit.app/installation.html#configuration> for available options.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups = mkIf (cfg.group == "bookorbit") {
+      bookorbit = { };
+    };
+
+    users.users = mkIf (cfg.user == "bookorbit") {
+      bookorbit = {
+        group = cfg.group;
+        description = "bookorbit Daemon user";
+        isSystemUser = true;
+      };
+    };
+
+    systemd.services = {
+      bookorbit = {
+        description = "BookOrbit";
+        after = [
+          "network-online.target"
+          "postgresql.target"
+          "bookorbit-migrate.service"
+        ];
+        requires = [ "bookorbit-migrate.service" ];
+        wants = [
+          "network-online.target"
+          "postgresql.target"
+        ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          ExecStart = getExe cfg.package;
+          StateDirectory = "bookorbit";
+          Environment = environment;
+          EnvironmentFile = cfg.environmentFile;
+
+          ProtectSystem = "full";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateMounts = true;
+          ProtectControlGroups = true;
+          ProtectKernelTunables = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          UMask = "0077";
+
+          CapabilityBoundingSet = [ "" ];
+          NoNewPrivileges = true;
+
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectClock = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+            "@chown"
+            "@chmod"
+          ];
+
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+            "AF_NETLINK"
+          ];
+
+          PrivateUsers = true;
+
+          LockPersonality = true;
+          ProtectHostname = true;
+          RestrictRealtime = true;
+          RestrictNamespaces = true;
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          DeviceAllow = [ "" ];
+        };
+      };
+
+      postgresql-setup.serviceConfig.ExecStartPost =
+        let
+          extensions = [
+            "uuid-ossp"
+            "pg_trgm"
+            "vector"
+          ];
+          sqlFile = pkgs.writeText "bookorbit-pgext-setup.sql" ''
+            ${lib.concatMapStringsSep "\n" (ext: "CREATE EXTENSION IF NOT EXISTS \"${ext}\";") extensions}
+          '';
+        in
+        mkIf cfg.createDatabaseLocally [
+          ''
+            ${lib.getExe' postgresqlPackage "psql"} -d "bookorbit" -f "${sqlFile}"
+          ''
+        ];
+
+      bookorbit-migrate = {
+        description = "BookOrbit database migration";
+        after = [ "postgresql.target" ];
+        wants = [ "postgresql.target" ];
+
+        serviceConfig = {
+          Type = "oneshot";
+          User = cfg.user;
+          Group = cfg.group;
+          Environment = environment;
+
+          ExecStart = getExe' cfg.package "bookorbit-migrate";
+        };
+      };
+    };
+
+    services.postgresql = mkIf cfg.createDatabaseLocally {
+      enable = true;
+      extensions = ps: with ps; [ pgvector ];
+      ensureDatabases = [ "bookorbit" ];
+      ensureUsers = [
+        {
+          name = "bookorbit";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.environment.PORT ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ iv-nn ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1bda1b0f5236..fbea7bf0d78f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -300,6 +300,7 @@ in
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
   bluesky-pds = runTest ./bluesky-pds.nix;
+  bookorbit = runTest ./web-apps/bookorbit.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
   boot-stage1 = runTest ./boot-stage1.nix;
diff --git a/nixos/tests/web-apps/bookorbit.nix b/nixos/tests/web-apps/bookorbit.nix
new file mode 100644
index 000000000000..9c30e35c09bb
--- /dev/null
+++ b/nixos/tests/web-apps/bookorbit.nix
@@ -0,0 +1,21 @@
+{ ... }:
+{
+  name = "bookorbit";
+
+  containers.machine = {
+    services.bookorbit = {
+      enable = true;
+      environment = {
+        JWT_SECRET = "abcdefghijklmnop";
+        SETUP_BOOTSTRAP_TOKEN = "abcdefgh";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit('bookorbit.service')
+
+    machine.wait_for_open_port(3000)
+    machine.succeed('curl --fail http://localhost:3000 | grep BookOrbit')
+  '';
+}
diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index c6a4e21767da..e58c655518b1 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -9,6 +9,7 @@
   pnpmConfigHook,
   ffmpeg,
   makeWrapper,
+  nixosTests,
 }:
 let
   pnpm = pnpm_11;
@@ -86,7 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) bookorbit;
+    };
+
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "BookOrbit, self-hosted library management and reading platform for ebooks, PDFs, audiobooks, and comics.";
