From: "Allen Liao" <wcliaw610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/maintainerr: init module
Date: Sun, 06 Dec 2026 21:13:28 +0000
Message-ID: <598460.patch.0398ea310a67@nixpkgs.nixlore.dev>
In-Reply-To: <598460@nixpkgs.nixlore.dev>
References: <598460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598460/commits/0398ea310a67d59222b40d927523be4393dd6c7b
X-GitHub-Login: allen-liaoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/maintainerr.nix   | 200 ++++++++++++++++++
 3 files changed, 203 insertions(+)
 create mode 100644 nixos/modules/services/misc/maintainerr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..49c9f53f886d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Maintainerr](https://maintainerr.info), a rules-based media library maintenance tool for Plex/Jellyfin. Available as [services.maintainerr](#opt-services.maintainerr.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a1b6b75b83c3..76b2004e04ae 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -959,6 +959,7 @@
   ./services/misc/llama-cpp.nix
   ./services/misc/local-content-share.nix
   ./services/misc/logkeys.nix
+  ./services/misc/maintainerr.nix
   ./services/misc/mame.nix
   ./services/misc/mbpfan.nix
   ./services/misc/mediatomb.nix
diff --git a/nixos/modules/services/misc/maintainerr.nix b/nixos/modules/services/misc/maintainerr.nix
new file mode 100644
index 000000000000..f4f498b9f8b3
--- /dev/null
+++ b/nixos/modules/services/misc/maintainerr.nix
@@ -0,0 +1,200 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.maintainerr;
+in
+{
+  options = {
+    services.maintainerr = {
+      enable = lib.mkEnableOption "Maintainerr, a rules-based media library maintenance tool for Plex/Jellyfin";
+
+      package = lib.mkPackageOption pkgs "maintainerr" { };
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/maintainerr";
+        description = ''
+          The directory where Maintainerr stores its database, logs, overlays
+          and the copy of its web UI that it stages on every start.
+        '';
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Open ports in the firewall for the Maintainerr web interface.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "maintainerr";
+        description = "User account under which Maintainerr runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "maintainerr";
+        description = "Group under which Maintainerr runs.";
+      };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = lib.types.attrsOf (
+            lib.types.oneOf [
+              lib.types.str
+              lib.types.int
+            ]
+          );
+          options = {
+            UI_PORT = lib.mkOption {
+              type = lib.types.port;
+              default = 6246;
+              description = "Port on which the Maintainerr web interface and API listen.";
+            };
+
+            UI_HOSTNAME = lib.mkOption {
+              type = lib.types.str;
+              default = "0.0.0.0";
+              example = "127.0.0.1";
+              description = "Address on which the Maintainerr web interface and API listen.";
+            };
+
+            BASE_PATH = lib.mkOption {
+              type = lib.types.str;
+              default = "";
+              example = "/maintainerr";
+              description = ''
+                Subpath under which Maintainerr is served, for use behind a
+                reverse proxy. Leave empty to serve from the root.
+              '';
+            };
+
+            TELEMETRY = lib.mkOption {
+              type = lib.types.enum [
+                "on"
+                "off"
+              ];
+              default = "off";
+              description = "Whether Maintainerr sends anonymous usage statistics to its developers.";
+            };
+          };
+        };
+        default = { };
+        description = ''
+          Environment variables used to configure Maintainerr.
+          See the upstream source for the full set, such as `LOG_LEVEL`,
+          `CORS_ALLOWED_ORIGINS` and `SPORTARR_NET`.
+
+          `DATA_DIR` is set from {option}`services.maintainerr.dataDir`.
+          Secrets such as `GITHUB_TOKEN` should be set through
+          {option}`services.maintainerr.environmentFiles` instead, as
+          values here end up in the world-readable Nix store.
+        '';
+        example = {
+          UI_PORT = 6246;
+          BASE_PATH = "/var/lib/maintainerr";
+          LOG_LEVEL = "debug";
+        };
+      };
+
+      environmentFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        example = [ "/run/secrets/maintainerr.env" ];
+        description = ''
+          Environment files passed to the Maintainerr service, for secrets such
+          as `GITHUB_TOKEN`. See {manpage}`systemd.exec(5)` for the format.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-maintainerr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.maintainerr = {
+      description = "Maintainerr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = lib.mapAttrs (_: toString) cfg.settings // {
+        DATA_DIR = cfg.dataDir;
+      };
+
+      serviceConfig = {
+        Type = "exec";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFiles;
+        SyslogIdentifier = "maintainerr";
+        Restart = "on-failure";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateIPC = true;
+        PrivateTmp = "disconnected";
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        ReadWritePaths = [ cfg.dataDir ];
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.UI_PORT ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "maintainerr") {
+      maintainerr = {
+        inherit (cfg) group;
+        isSystemUser = true;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "maintainerr") {
+      maintainerr = { };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    allen-liaoo
+  ];
+}
