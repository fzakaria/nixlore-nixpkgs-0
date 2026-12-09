From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/policyserv-setup-bot: init
Date: Wed, 09 Dec 2026 16:31:41 +0000
Message-ID: <599908.patch.71fa7ac2eca1@nixpkgs.nixlore.dev>
In-Reply-To: <599908@nixpkgs.nixlore.dev>
References: <599908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599908/commits/71fa7ac2eca114d85f26575d9d819055814f7aea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 340dd4cfc907b4c107512e80aa725929a94447cf)
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/matrix/policyserv-setup-bot.nix  | 146 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 nixos/modules/services/matrix/policyserv-setup-bot.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 712e3b38ff88..e191d657bd10 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -862,6 +862,7 @@
   ./services/matrix/mautrix-whatsapp.nix
   ./services/matrix/mjolnir.nix
   ./services/matrix/pantalaimon.nix
+  ./services/matrix/policyserv-setup-bot.nix
   ./services/matrix/policyserv.nix
   ./services/matrix/rust-federation-tester.nix
   ./services/matrix/synapse-auto-compressor.nix
diff --git a/nixos/modules/services/matrix/policyserv-setup-bot.nix b/nixos/modules/services/matrix/policyserv-setup-bot.nix
new file mode 100644
index 000000000000..fb948a78f47b
--- /dev/null
+++ b/nixos/modules/services/matrix/policyserv-setup-bot.nix
@@ -0,0 +1,146 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkPackageOption
+    mkOption
+    types
+    ;
+
+  cfg = config.services.policyserv-setup-bot;
+in
+
+{
+  options.services.policyserv-setup-bot = {
+    enable = mkEnableOption "policyserv setup bot";
+
+    package = mkPackageOption pkgs "policyserv-setup-bot" { };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = with types; attrsOf str;
+        options = {
+          SAFETY_TEAM_ROOM_ID = mkOption {
+            type = types.str;
+            example = "!room:example.org";
+            description = ''
+              Room identifier for the management room.
+
+              The room must already exist and have a pending invite for the
+              account.
+            '';
+          };
+
+          STORAGE_PATH = mkOption {
+            type = types.str;
+            default = "/var/lib/policyserv-setup-bot";
+            description = ''
+              Path there the bot stores state.
+            '';
+          };
+
+          POLICYSERV_BASE_URL = mkOption {
+            type = types.str;
+            example = "https://policyserv.example.org";
+            description = ''
+              Base URL of your policyserv deployment.
+            '';
+          };
+
+          POLICYSERV_SERVER_NAME = mkOption {
+            type = types.str;
+            default = "/var/lib/policyserv-setup-bot";
+            description = ''
+              Hostname of your policserv deployment.
+            '';
+          };
+
+          POLICYSERV_EVENT_SIGNING_KEY = mkOption {
+            type = types.str;
+            description = ''
+              Public event key of your policyserv deployment.
+
+              The `policyserv.service` logs the public key on startup.
+            '';
+          };
+        };
+      };
+      description = ''
+        Environment variables that configure policyserv-setup-bot.
+
+        Check the
+        [example](https://github.com/matrix-org/policyserv-setup-bot#docker) for
+        possible variables.
+
+        Use the {option}`environmentFiles` option to pass secrets.
+      '';
+    };
+
+    environmentFiles = mkOption {
+      type =
+        with types;
+        listOf (pathWith {
+          inStore = false;
+        });
+      default = [ ];
+      example = [ "/run/keys/policyserv-setup-bot.env" ];
+      description = ''
+        Environment files that can be used to pass secrets.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.policyserv-setup-bot = {
+      wantedBy = [ "multi-user.target" ];
+      environment = cfg.settings;
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFiles;
+        Restart = "on-failure";
+        StateDirectory = "policyserv-setup-bot";
+        WorkingDirectory = "%S/policyserv-setup-bot";
+        UMask = "0077";
+
+        CapabilityBoundingSet = [ "" ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # nodejs jit
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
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
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+      };
+    };
+  };
+}
