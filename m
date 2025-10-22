From: "Kai Berszin" <gh@kai.run>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nylon-wg: init
Date: Wed, 22 Oct 2025 16:39:45 +0000
Message-ID: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
In-Reply-To: <454600@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600/commits/dfa76d89eb1861b4aa363af3081cea2eb301c486
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/nylon-wg.nix  | 129 ++++++++++++++++++
 3 files changed, 132 insertions(+)
 create mode 100644 nixos/modules/services/networking/nylon-wg.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 9d4f926dc718..b5778f7a7fbc 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -38,6 +38,8 @@
 
 - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
 
+- [Nylon](https://github.com/encodeous/nylon/), a Resilient Overlay Network built from WireGuard, designed to be performant, secure, reliable, and most importantly, easy to use available as [services.networking.nylon-wg](#opt-services.nylon-wg.enable).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 62af18754cb5..06b95b1ec76a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1309,6 +1309,7 @@
   ./services/networking/ntp/ntpd.nix
   ./services/networking/ntp/openntpd.nix
   ./services/networking/nullidentdmod.nix
+  ./services/networking/nylon-wg.nix
   ./services/networking/nylon.nix
   ./services/networking/ocserv.nix
   ./services/networking/ofono.nix
diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
new file mode 100644
index 000000000000..cc6d58795070
--- /dev/null
+++ b/nixos/modules/services/networking/nylon-wg.nix
@@ -0,0 +1,129 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.nylon-wg;
+  # Is there a better way? lib.isPath does not work
+  keyIsPath = builtins.match "^/.+" cfg.node.key != null;
+  nodeBaseCfg = pkgs.writeText "node_base.yml" (
+    ''
+      id: "${cfg.node.id}"
+      port: ${builtins.toString cfg.node.port}
+      interfacename: "${cfg.node.interface}"
+      logpath: "${builtins.toString cfg.node.logPath}"
+      nonetconfigure: ${lib.boolToString cfg.node.noNetConfigure}
+      usesystemrouting: ${lib.boolToString cfg.node.useSystemRouting}
+      disablerouting: ${lib.boolToString cfg.node.disableRouting}
+    ''
+    + lib.optionalString (!keyIsPath) ''
+      key: ${cfg.node.key}
+    ''
+  );
+in
+{
+  options = {
+    services.nylon-wg = {
+      enable = lib.mkEnableOption "Nylon - Resilient Overlay Network built from WireGuard";
+
+      centralConfig = lib.mkOption {
+        type = with lib.types; path;
+        description = "Path to nylon central config.";
+      };
+
+      node = {
+        key = lib.mkOption {
+          type = with lib.types; either path str;
+          description = ''
+            Node key as string or path to node key
+            A path is preferred as else the key will be commited to the nix-store.
+          '';
+        };
+        port = lib.mkOption {
+          type = with lib.types; int;
+          default = 57175;
+          description = "Port for nylon to listen on.";
+        };
+        interface = lib.mkOption {
+          type = with lib.types; str;
+          default = "nylon";
+          description = "Interface for nylon to listen on.";
+        };
+        id = lib.mkOption {
+          type = with lib.types; str;
+          description = "Nylon node id";
+        };
+        logPath = lib.mkOption {
+          type = with lib.types; nullOr path;
+          default = null;
+          description = "Log to this file";
+        };
+        noNetConfigure = lib.mkOption {
+          type = with lib.types; bool;
+          default = false;
+          description = "Do not configure the system network settings.";
+        };
+        useSystemRouting = lib.mkOption {
+          type = with lib.types; bool;
+          default = false;
+          description = "Use the system route table to forward packets";
+        };
+        disableRouting = lib.mkOption {
+          type = with lib.types; bool;
+          default = false;
+          description = "Do not route traffic through this node";
+        };
+      };
+      openFirewall = lib.mkOption {
+        type = with lib.types; bool;
+        default = true;
+        description = "Configure firewall to trust nylon port and interface";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedUDPPorts = [ cfg.node.port ];
+      trustedInterfaces = [ cfg.node.interface ];
+    };
+
+    boot.kernel.sysctl = lib.mkIf cfg.node.useSystemRouting {
+      "net.ipv4.conf.all.forwarding" = lib.mkOverride 97 true;
+      "net.ipv6.conf.all.forwarding" = lib.mkOverride 97 true;
+    };
+
+    systemd.services.nylon-wg = {
+      description = "Nylon - Resilient Overlay Network built from WireGuard";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig =
+        let
+          sh = lib.getExe' pkgs.bash "sh";
+          cat = lib.getExe' pkgs.coreutils "cat";
+          echo = lib.getExe' pkgs.coreutils "echo";
+          rm = lib.getExe' pkgs.coreutils "rm";
+          nylon-wg = lib.getExe pkgs.nylon-wg;
+          keyLine = ''${echo} -en "\nkey: " && ${cat} ${cfg.node.key}'';
+        in
+        {
+          RuntimeDirectory = "nylon-wg";
+          WorkingDirectory = "%t/nylon-wg";
+          RuntimeDirectoryMode = "0640";
+          UMask = "0007";
+          ExecStartPre = "${sh} -c '{ ${cat} ${nodeBaseCfg} ${
+            lib.optionalString keyIsPath ("&& " + keyLine)
+          } ;} > node.yaml'";
+          ExecStart = "${nylon-wg} run -c ${cfg.centralConfig} -n node.yaml";
+          ExecStop = "-${rm} -f node.yaml";
+          Restart = "always";
+          RestartSec = "10s";
+        };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ smephite ];
+}
