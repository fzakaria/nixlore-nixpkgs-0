From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vuls: init
Date: Tue, 29 Jul 2025 06:50:32 +0000
Message-ID: <429283.patch.dd6b706dd33e@nixpkgs.nixlore.dev>
In-Reply-To: <429283@nixpkgs.nixlore.dev>
References: <429283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429283/commits/dd6b706dd33e720a6f57e5c384be084e031513c6
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/security/vuls.nix               | 66 +++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/security/vuls.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 918236f36d66..8939b9e1c3b8 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -142,6 +142,8 @@
 
 - [nvme-rs](https://github.com/liberodark/nvme-rs), NVMe monitoring [services.nvme-rs](#opt-services.nvme-rs.enable).
 
+- [vuls](https://github.com/future-architect/vuls), an agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries and Network devices. Available as [services.vuls](#opt-services.vuls.enable)
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9507f4472eb9..9fe57752cc6b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -401,6 +401,7 @@
   ./security/sudo.nix
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
+  ./security/vuls.nix
   ./security/wrappers/default.nix
   ./services/accessibility/orca.nix
   ./services/accessibility/speechd.nix
diff --git a/nixos/modules/security/vuls.nix b/nixos/modules/security/vuls.nix
new file mode 100644
index 000000000000..5b0bd8d3f175
--- /dev/null
+++ b/nixos/modules/security/vuls.nix
@@ -0,0 +1,66 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.vuls;
+in
+{
+  meta.maintainers = [ lib.maintainers.kashw2 ];
+
+  options.services.vuls = {
+    enable = lib.mkEnableOption "Vuls, an Agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries, Network devices.";
+
+    package = lib.mkPackageOption pkgs "vuls" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open port in the firewall for the Vuls web interface.";
+    };
+
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "The listen address the server should serve from.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5515;
+      description = "The port the Vuls UI should run on.";
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      description = "The path to the configuration file.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.vuls = {
+      description = "Vuls, an Agent-less vulnerability scanner";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = ''
+          ${pkgs.vuls}/bin/vuls server \
+          ${
+            lib.optionalString cfg.configFile != null ''
+              -config=${cfg.configFile} \
+            ''
+          }
+            -listen=${cfg.listenAddress}:${toString cfg.port}
+        '';
+        DynamicUser = true;
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
