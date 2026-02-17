From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/relay-server: init module
Date: Tue, 17 Feb 2026 05:39:04 +0000
Message-ID: <491293.patch.1550dfc9a1e7@nixpkgs.nixlore.dev>
In-Reply-To: <491293@nixpkgs.nixlore.dev>
References: <491293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491293/commits/1550dfc9a1e7b7c7105ced86001c580b3a5a857e
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/relay-server.nix      | 168 ++++++++++++++++++
 3 files changed, 171 insertions(+)
 create mode 100644 nixos/modules/services/networking/relay-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index a708c285091b..70ab92393777 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -54,6 +54,8 @@
 
 - [Ente Auth](https://ente.io/auth/), an open source 2FA authenticator, with end-to-end encrypted backups. Available as [programs.ente-auth](#opt-programs.ente-auth.enable).
 
+- [relay-server](https://github.com/No-Instructions/Relay), the server component of the Relay obsidian plugin. Available as [services.relay-server](#opt-services.relay-server.enable).
+
 - [Dawarich](https://dawarich.app/), a self-hostable location history tracker. Available as [services.dawarich](#opt-services.dawarich.enable).
 
 - [Howdy](https://github.com/boltgolt/howdy), a Windows Hello™ style facial authentication program for Linux.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2db1636f824e..6ad0ef4429df 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1351,6 +1351,7 @@
   ./services/networking/rdnssd.nix
   ./services/networking/realm.nix
   ./services/networking/redsocks.nix
+  ./services/networking/relay-server.nix
   ./services/networking/resilio.nix
   ./services/networking/robustirc-bridge.nix
   ./services/networking/rosenpass.nix
diff --git a/nixos/modules/services/networking/relay-server.nix b/nixos/modules/services/networking/relay-server.nix
new file mode 100644
index 000000000000..a26a3f1bf14b
--- /dev/null
+++ b/nixos/modules/services/networking/relay-server.nix
@@ -0,0 +1,168 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.relay-server;
+  format = pkgs.formats.toml { };
+
+  configFile = format.generate "relay.toml" cfg.settings;
+in
+{
+  meta.maintainers = with lib.maintainers; [ sweenu ];
+
+  options.services.relay-server = {
+    enable = lib.mkEnableOption "Relay Server, a self-hosted collaboration server for Relay.md";
+
+    package = lib.mkPackageOption pkgs "relay-server" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+
+        options = {
+          server = {
+            url = lib.mkOption {
+              type = lib.types.str;
+              example = "http://relay-server.my-network.internal:8080";
+              default = "http://localhost:${builtins.toString cfg.settings.server.port}";
+              defaultText = "http://localhost:8080";
+              description = ''
+                The external URL where the relay server is accessible.
+                This should match the URL you configure in the Relay Obsidian plugin.
+              '';
+            };
+
+            host = lib.mkOption {
+              type = lib.types.str;
+              default = "0.0.0.0";
+              description = "Address to bind to.";
+            };
+
+            port = lib.mkOption {
+              type = lib.types.port;
+              default = 8080;
+              description = "Port to listen on.";
+            };
+          };
+
+          store = lib.mkOption {
+            type = lib.types.attrsOf lib.types.anything;
+            default = {
+              type = "filesystem";
+              path = "/var/lib/relay-server/data";
+            };
+            example = lib.literalExpression ''
+              {
+                type = "aws";
+                bucket = "my-bucket";
+                region = "us-east-1";
+              }
+            '';
+            description = ''
+              Storage backend configuration.
+              Supports `filesystem`, `aws` (S3), `cloudflare` (R2), and other S3-compatible stores.
+            '';
+          };
+
+          auth = lib.mkOption {
+            type = lib.types.listOf (
+              lib.types.submodule {
+                options = {
+                  key_id = lib.mkOption {
+                    type = lib.types.str;
+                    description = "The key identifier.";
+                  };
+                  public_key = lib.mkOption {
+                    type = lib.types.str;
+                    description = "The base64-encoded public key.";
+                  };
+                };
+              }
+            );
+            default = [
+              {
+                key_id = "relay_2025_10_22";
+                public_key = "/6OgBTHaRdWLogewMdyE+7AxnI0/HP3WGqRs/bYBlFg=";
+              }
+              {
+                key_id = "relay_2025_10_23";
+                public_key = "fbm9JLHrwPpST5HAYORTQR/i1VbZ1kdp2ZEy0XpMbf0=";
+              }
+            ];
+            description = ''
+              Authentication keys for the Relay.md control plane.
+              The default keys are the official Relay.md public keys.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for relay-server in TOML format.
+        See <https://github.com/No-Instructions/relay-server/blob/main/crates/relay.toml.example> for available options.
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Environment variables to set for the relay-server service.
+        Note: Do not use this for secrets; use {option}`environmentFile` instead.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to an environment file containing secrets.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.relay-server = {
+      description = "Relay Server for Relay.md";
+      documentation = [ "https://github.com/No-Instructions/relay-server" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      inherit (cfg) environment;
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} serve --config ${configFile}";
+        StateDirectory = "relay-server";
+        DynamicUser = true;
+        Restart = "on-failure";
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+        # Hardening
+        AmbientCapabilities = [ "" ];
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostUserNamespaces = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+}
