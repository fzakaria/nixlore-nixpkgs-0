From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lorry: init module
Date: Sun, 27 Sep 2026 12:31:28 +0000
Message-ID: <567473.patch.6c52cdaa4dd2@nixpkgs.nixlore.dev>
In-Reply-To: <567473@nixpkgs.nixlore.dev>
References: <567473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567473/commits/6c52cdaa4dd250b526aac93f4ff8667556123543
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add services.lorry, a systemd service for the Lorry software asset
mirroring system, configured via a generated TOML file and hardened
with DynamicUser.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/lorry.nix         | 103 ++++++++++++++++++
 3 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/services/misc/lorry.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..8f81eed890af 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -62,6 +62,8 @@
 
 - [Grist](https://www.getgrist.com/), a powerful spreadsheet alternative. Available as [services.grist](#opt-services.grist.enable).
 
+- [Lorry](https://lorry.software), a high performance software asset mirroring system. Available as [services.lorry](#opt-services.lorry.enable).
+
 - [Pumpkin](https://pumpkinmc.org/), a Minecraft server implementation written entirely in Rust, focused on performance and configurability. Available as [services.pumpkin](#opt-services.pumpkin.enable).
 
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..522e0dad1d87 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -940,6 +940,7 @@
   ./services/misc/llama-cpp.nix
   ./services/misc/local-content-share.nix
   ./services/misc/logkeys.nix
+  ./services/misc/lorry.nix
   ./services/misc/mame.nix
   ./services/misc/mbpfan.nix
   ./services/misc/mediatomb.nix
diff --git a/nixos/modules/services/misc/lorry.nix b/nixos/modules/services/misc/lorry.nix
new file mode 100644
index 000000000000..e78ef967b32a
--- /dev/null
+++ b/nixos/modules/services/misc/lorry.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.lorry;
+  format = pkgs.formats.toml { };
+  configFile = format.generate "lorry.toml" cfg.settings;
+in
+{
+  meta.maintainers = with lib.maintainers; [ shymega ];
+
+  options.services.lorry = {
+    enable = lib.mkEnableOption "Lorry, a high performance software asset mirroring system";
+
+    package = lib.mkPackageOption pkgs "lorry" { };
+
+    openFirewall = lib.mkEnableOption "opening the firewall for the Lorry HTTP port";
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Environment file for the Lorry service, e.g. one setting
+        `LORRY_GITLAB_PRIVATE_TOKEN`, `LORRY_GITHUB_PRIVATE_TOKEN` or
+        `LORRY_SMTP_PASSWORD`.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = format.type;
+
+        options = {
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 3000;
+            description = "Port on which Lorry listens for HTTP requests.";
+          };
+
+          statedb = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/lorry/lorry.sqlite3";
+            description = "Path to the SQLite database used for mirror scheduling and history.";
+          };
+
+          working-area = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/lorry/working-area";
+            description = ''
+              Directory in which Lorry stores mirrored Git repositories and
+              raw-file assets. Can be safely deleted, at the cost of having
+              to re-mirror everything.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for Lorry, written to a TOML file. See
+        <https://lorry.software/configuration/> for the full set of
+        available options, such as `downstream` and `config-source`.
+      '';
+      example = {
+        downstream = {
+          kind = "local";
+          base-dir = "/var/lib/lorry/mirrors";
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
+
+    systemd.services.lorry = {
+      description = "Lorry software asset mirroring system";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "network-online.target"
+      ];
+      wants = [ "network-online.target" ];
+      restartTriggers = [ configFile ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
+        WorkingDirectory = "/var/lib/lorry";
+        DynamicUser = true;
+        StateDirectory = "lorry";
+        Restart = "on-failure";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+        NoNewPrivileges = true;
+        ProtectHome = true;
+        ProtectSystem = "strict";
+      };
+    };
+  };
+}
