From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/elk: init
Date: Sun, 30 Aug 2026 10:52:15 +0000
Message-ID: <557977.patch.2c5d2fc7e473@nixpkgs.nixlore.dev>
In-Reply-To: <557977@nixpkgs.nixlore.dev>
References: <557977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557977/commits/2c5d2fc7e473256eca455f024e76d6106295a486
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/elk.nix       | 116 ++++++++++++++++++
 3 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/elk.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 61904296d91f..9de8bf7470df 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -78,6 +78,8 @@
 
 - [Freescout](https://freescout.net/), a free, open source Helpdesk and shared mailbox. Available as [services.freescout](#opt-services.freescout.enable).
 
+- [Elk](https://github.com/elk-zone/elk), a nimble Mastodon web client. Available as [services.elk](#opt-services.elk.enable).
+
 - [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
 
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fef459fe7e89..38244d5c4356 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1706,6 +1706,7 @@
   ./services/web-apps/drasl.nix
   ./services/web-apps/drupal.nix
   ./services/web-apps/echoip.nix
+  ./services/web-apps/elk.nix
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ente.nix
   ./services/web-apps/fediwall.nix
diff --git a/nixos/modules/services/web-apps/elk.nix b/nixos/modules/services/web-apps/elk.nix
new file mode 100644
index 000000000000..bb67a5786555
--- /dev/null
+++ b/nixos/modules/services/web-apps/elk.nix
@@ -0,0 +1,116 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    boolToString
+    isBool
+    mapAttrs
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.services.elk;
+in
+{
+  options.services.elk = {
+    enable = mkEnableOption "Elk, a nimble Mastodon web client";
+
+    package = mkPackageOption pkgs "elk" { };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Whether to open the firewall for the specified port.";
+    };
+
+    settings = mkOption {
+      default = { };
+      description = ''
+        Environment variables for the Elk server process, see
+        <https://github.com/elk-zone/elk/blob/main/nuxt.config.ts>
+        for supported keys.
+      '';
+      type = types.submodule {
+        freeformType =
+          with types;
+          attrsOf (oneOf [
+            bool
+            int
+            str
+          ]);
+
+        options = {
+          HOST = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = "The address to listen on.";
+          };
+
+          PORT = mkOption {
+            type = types.port;
+            default = 3000;
+            description = "The port to listen on.";
+          };
+        };
+      };
+      example = {
+        PORT = 3000;
+        NUXT_PUBLIC_DEFAULT_SERVER = "mastodon.social";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.elk.settings.NUXT_STORAGE_FS_BASE = lib.mkDefault "/var/lib/elk";
+
+    systemd.services.elk = {
+      environment = mapAttrs (_: v: if isBool v then boolToString v else toString v) cfg.settings;
+
+      description = "Elk, a nimble Mastodon web client";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        StateDirectory = "elk";
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = 3;
+        DynamicUser = true;
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.PORT ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+}
