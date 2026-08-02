From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/omniroute: init module
Date: Sun, 02 Aug 2026 15:31:34 +0000
Message-ID: <548454.patch.682096be7038@nixpkgs.nixlore.dev>
In-Reply-To: <548454@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454/commits/682096be7038a86337aafa8d213aa3364d204f9f
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode + calude-opus-5
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/omniroute.nix | 125 ++++++++++++++++++
 3 files changed, 128 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/omniroute.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8f756ce7a253..ec90180e5caf 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -99,6 +99,8 @@
 
 - [LibreQoS](https://libreqos.io/), a traffic shaping and quality-of-experience management platform for ISPs. Available as [services.libreqos](#opt-services.libreqos.enable).
 
+- [OmniRoute](https://www.omniroute.online/), an AI gateway supporting more than 300 providers. Available as [services.omniroute](#opt-services.omniroute.enable).
+
 - [Noctalia](https://noctalia.dev), a sleek and customizable desktop shell crafted for Wayland. Available as [programs.noctalia](#opt-programs.noctalia.enable).
 
 - [Watt](https://github.com/NotAShelf/watt), a CPU frequency and power management daemon for Linux. Available as [services.watt](#opt-services.watt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a872e4a009d..8743d3c3399d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1824,6 +1824,7 @@
   ./services/web-apps/nostr-rs-relay.nix
   ./services/web-apps/ocis.nix
   ./services/web-apps/olivetin.nix
+  ./services/web-apps/omniroute.nix
   ./services/web-apps/oncall.nix
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
new file mode 100644
index 000000000000..ee782bb33078
--- /dev/null
+++ b/nixos/modules/services/web-apps/omniroute.nix
@@ -0,0 +1,125 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.omniroute;
+  dataDir = "/var/lib/omniroute";
+in
+{
+  options.services.omniroute = {
+    enable = lib.mkEnableOption "OmniRoute AI gateway";
+    package = lib.mkPackageOption pkgs "omniroute" { };
+
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        submodule {
+          freeformType = attrsOf (
+            nullOr (
+              coercedTo
+                (oneOf [
+                  bool
+                  int
+                ])
+                lib.toJSON
+                (oneOf [
+                  str
+                  path
+                  package
+                ])
+            )
+          );
+          options = {
+            OMNIROUTE_SHOW_LOG = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              apply = value: if value then "1" else "0";
+              description = ''
+                Whether to expose the service logs to the system journal.
+              '';
+            };
+          };
+        };
+      description = ''
+        Freeform attribute where all environment variables that OmniRoute supports can be set.
+        A full list is found at [ENVIRONMENT.md](https://github.com/diegosouzapw/OmniRoute/blob/main/docs/reference/ENVIRONMENT.md)
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      description = ''
+        Additional files that are passed as environment variables.
+        Useful for secrets.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.omniroute.settings.DATA_DIR = dataDir;
+
+    systemd.services.omniroute = {
+      description = "OmniRoute AI gateway";
+      documentation = [ "https://github.com/diegosouzapw/OmniRoute" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = cfg.settings;
+
+      serviceConfig = {
+        Type = "exec";
+        DynamicUser = true;
+
+        StateDirectory = "omniroute";
+        WorkingDirectory = dataDir;
+
+        ExecStart = "${lib.getExe cfg.package} --no-open";
+        Restart = "on-failure";
+
+        EnvironmentFile = cfg.environmentFiles;
+
+        # Hardening
+        ProtectHome = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        PrivateUsers = true;
+        ProtectProc = "ptraceable";
+        ProcSubset = "pid";
+        RestrictRealtime = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX" # Required for JS os.homedir() function
+        ];
+        RestrictNamespaces = [
+          # user, pid and net are required for the chromium-internal sandbox
+          "~uts"
+          "~mnt"
+          "~cgroup"
+          "~ipc"
+        ];
+        CapabilityBoundingSet = null;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          # @privileged (partially implicity allowed) and @mount are required for the chromium-internal sandbox
+          "@system-service"
+          "@mount"
+          "~@resources"
+        ];
+        SystemCallErrorNumber = "EPERM";
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ mynacol ];
+}
