From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ygege: init
Date: Mon, 08 Dec 2025 14:40:36 +0000
Message-ID: <469008.patch.ceb47dacc43e@nixpkgs.nixlore.dev>
In-Reply-To: <469008@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008/commits/ceb47dacc43ef25b17520c2b2cdbb6b68754f6da
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/ygege.nix     | 113 ++++++++++++++++++
 3 files changed, 116 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/ygege.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 1530959a82f8..027e723ef94d 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -34,6 +34,8 @@
 
 - [Komodo Periphery](https://github.com/moghtech/komodo), a multi-server Docker and Git deployment agent by Komodo. Available as [services.komodo-periphery](#opt-services.komodo-periphery.enable).
 
+- [Ygégé](https://ygege.lila.ws/), a high-performance indexer for YGG Torrent. Available as `services.ygege`.
+
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 10823b360fa8..3372a173701a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1753,6 +1753,7 @@
   ./services/web-apps/windmill.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
+  ./services/web-apps/ygege.nix
   ./services/web-apps/your_spotify.nix
   ./services/web-apps/youtrack.nix
   ./services/web-apps/zabbix.nix
diff --git a/nixos/modules/services/web-apps/ygege.nix b/nixos/modules/services/web-apps/ygege.nix
new file mode 100644
index 000000000000..c5d25434297e
--- /dev/null
+++ b/nixos/modules/services/web-apps/ygege.nix
@@ -0,0 +1,113 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.ygege;
+in
+{
+  meta.maintainers = with lib.maintainers; [ nyanloutre ];
+
+  options.services.ygege = {
+    enable = lib.mkEnableOption "High-performance indexer for YGG Torrent";
+
+    package = lib.mkPackageOption pkgs "ygege" { };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = {
+        BIND_IP = "127.0.0.1";
+        BIND_PORT = "8715";
+        LOG_LEVEL = "warn";
+      };
+      example = {
+        YGG_USERNAME = "your_ygg_username";
+        YGG_PASSWORD = "your_ygg_password";
+        BIND_IP = "0.0.0.0";
+        BIND_PORT = "8715";
+        LOG_LEVEL = "debug";
+      };
+      description = ''
+        Environment variables to set for the service.
+
+        Warning: do not set confidential information here
+        because it is world-readable in the Nix store.
+        Secrets should be specified using {option}`environmentFile`.
+
+        See [Ygege documentation] for all available options.
+
+        [Ygege documentation]: https://ygege.lila.ws/configuration#variables-denvironnement
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Environment file for specifying additional settings such as secrets.
+
+        See [Ygege documentation] for all available options.
+
+        [Ygege documentation]: https://ygege.lila.ws/configuration#variables-denvironnement
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.ygege.environment = {
+      BIND_IP = lib.mkDefault "127.0.0.1";
+      BIND_PORT = lib.mkDefault "8715";
+      LOG_LEVEL = lib.mkDefault "warn";
+    };
+
+    systemd.services.ygege = {
+      description = "High-performance indexer for YGG Torrent";
+
+      environment = cfg.environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "always";
+
+        DynamicUser = true;
+        StateDirectory = "ygege";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "/var/lib/ygege";
+        EnvironmentFile = cfg.environmentFile;
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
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
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0066";
+      };
+
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
