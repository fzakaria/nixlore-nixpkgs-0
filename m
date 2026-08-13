From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/krill: init
Date: Thu, 13 Aug 2026 11:39:04 +0000
Message-ID: <552258.patch.4188789b7060@nixpkgs.nixlore.dev>
In-Reply-To: <552258@nixpkgs.nixlore.dev>
References: <552258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552258/commits/4188789b70600867285dde96d1d69156ad86d75f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/krill.nix   | 112 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 nixos/modules/services/networking/krill.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index a837dc7d2bd6..702734864c50 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -78,6 +78,8 @@
 
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
 
+- [Krill](https://nlnetlabs.nl/projects/krill/about), RPKI CA and Publication Server written in Rust. Available as [services.krill](#opt-services.krill.enable).
+
 - [stash-clipboard](https://github.com/NotAShelf/stash), a Wayland clipboard "manager" with fast persistent history and multi-media support. Available as [services.stash-clipboard](#opt-services.stash-clipboard.enable).
 
 - [OO7](https://github.com/linux-credentials/oo7) is a desktop-agnostic Secret Service provider. Available as [services.oo7](#opt-services.oo7.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3f6378485322..85496c26b305 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1292,6 +1292,7 @@
   ./services/networking/knot-resolver.nix
   ./services/networking/knot.nix
   ./services/networking/kresd.nix
+  ./services/networking/krill.nix
   ./services/networking/lambdabot.nix
   ./services/networking/legit.nix
   ./services/networking/libreswan.nix
diff --git a/nixos/modules/services/networking/krill.nix b/nixos/modules/services/networking/krill.nix
new file mode 100644
index 000000000000..727d2fd4f369
--- /dev/null
+++ b/nixos/modules/services/networking/krill.nix
@@ -0,0 +1,112 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.krill;
+  toml = pkgs.formats.toml { };
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.stepbrobd ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  options.services.krill = {
+    enable = lib.mkEnableOption "Krill, RPKI CA and Publication Server";
+
+    package = lib.mkPackageOption pkgs "krill" { };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/krill";
+      description = ''
+        Environment file for krill.
+
+        Krill requires an admin token to start.
+        Use this file to provide `KRILL_ADMIN_TOKEN=...`
+        (e.g. via agenix or sops-nix).
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = toml.type;
+        options = {
+          storage_uri = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/krill/data";
+            description = ''
+              Where Krill stores its data e.g. CA keys and the publication repository.
+              The default keeps it inside service state directory.
+            '';
+          };
+          log_type = lib.mkOption {
+            type = lib.types.enum [
+              "stderr"
+              "file"
+              "syslog"
+            ];
+            default = "stderr";
+            description = "Where Krill logs to.";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration written to `krill.conf`.
+        See <https://krill.docs.nlnetlabs.nl/en/stable/config.html> for available options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.krill = {
+      description = "Krill RPKI CA and Publication Server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "exec";
+        ExecStart = "${lib.getExe' cfg.package "krill"} --config ${toml.generate "krill.conf" cfg.settings}";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = 10;
+        StateDirectory = "krill";
+        StateDirectoryMode = "0700";
+        RuntimeDirectory = "krill";
+        UMask = "0077";
+        CapabilityBoundingSet = [ "" ];
+        DynamicUser = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+      };
+    };
+  };
+}
