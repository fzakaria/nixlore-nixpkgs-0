From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fingerd: add NixOS service module
Date: Fri, 01 May 2026 21:31:34 +0000
Message-ID: <515621.patch.71e3b34bc153@nixpkgs.nixlore.dev>
In-Reply-To: <515621@nixpkgs.nixlore.dev>
References: <515621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515621/commits/71e3b34bc1533a9fb7fa8f550826f6b25d9191b8
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add services.fingerd options and a hardened systemd service, register the module, and document the new service for the release.

Assisted-by: Codex (gpt-6-luna)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/fingerd.nix | 96 +++++++++++++++++++
 3 files changed, 99 insertions(+)
 create mode 100644 nixos/modules/services/networking/fingerd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 284de5d3e13c..93ece5b7e9d0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -110,6 +110,8 @@
 
 - [gophernicus](https://github.com/gophernicus/gophernicus), a modern gopher daemon. Available at [services.gophernicus](#opt-services.gophernicus.enable).
 
+- [fingerd](https://github.com/PennockTech/fingerd), a Go implementation of the Finger protocol daemon. Available as [services.fingerd](#opt-services.fingerd.enable).
+
 - [GARM](https://github.com/cloudbase/garm), a self-hosted, multi-provider runner manager for GitHub Actions and Gitea Actions. Available as [services.garm](#opt-services.garm.enable).
 
 - [Loops](https://joinloops.org), web application for federated short video sharing. Available at [services.loops-server](#opt-services.loops-server.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df184e2caec5..67b2a58866ab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1239,6 +1239,7 @@
   ./services/networking/fastnetmon-advanced.nix
   ./services/networking/fedimintd.nix
   ./services/networking/ferm.nix
+  ./services/networking/fingerd.nix
   ./services/networking/firefox-syncserver.nix
   ./services/networking/fireqos.nix
   ./services/networking/firewall-firewalld.nix
diff --git a/nixos/modules/services/networking/fingerd.nix b/nixos/modules/services/networking/fingerd.nix
new file mode 100644
index 000000000000..ac510d31af6d
--- /dev/null
+++ b/nixos/modules/services/networking/fingerd.nix
@@ -0,0 +1,96 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.fingerd;
+in
+{
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  options.services.fingerd = {
+    enable = lib.mkEnableOption "the fingerd finger protocol daemon";
+
+    package = lib.mkPackageOption pkgs "fingerd" { };
+
+    listen = lib.mkOption {
+      type = lib.types.str;
+      default = ":79";
+      example = ":1079";
+      description = ''
+        Address to listen on. Use ":1079" with packet redirection for port 79.
+        See the package documentation for security recommendations.
+      '';
+    };
+
+    homesDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/home";
+      description = "Directory containing user home directories.";
+    };
+
+    aliasFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = "/etc/finger.conf";
+      description = "Path to alias file. Set to null to disable.";
+    };
+
+    extraFlags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "Additional command-line flags to pass to fingerd.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.fingerd = {
+      description = "Finger daemon (Go implementation)";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.escapeShellArgs (
+          [
+            (lib.getExe cfg.package)
+            "-listen"
+            cfg.listen
+            "-homes-dir"
+            cfg.homesDir
+          ]
+          ++ lib.optionals (cfg.aliasFile != null) [
+            "-alias-file"
+            cfg.aliasFile
+          ]
+          ++ cfg.extraFlags
+        );
+
+        Restart = "always";
+        DynamicUser = true;
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        ProtectHome = "read-only";
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        RestrictSUIDSGID = true;
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        ReadOnlyPaths = [
+          "/etc"
+          cfg.homesDir
+        ];
+      };
+    };
+  };
+}
