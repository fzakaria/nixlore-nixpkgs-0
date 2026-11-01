From: "Zhang Jingqiang" <zh_jq@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/vey-proxy: init
Date: Sun, 01 Nov 2026 16:57:13 +0000
Message-ID: <581836.patch.18e38214be21@nixpkgs.nixlore.dev>
In-Reply-To: <581836@nixpkgs.nixlore.dev>
References: <581836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581836/commits/18e38214be216e137550592a6550c2ed36230b68
X-GitHub-Login: zh-jq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/vey-proxy.nix | 49 +++++++++++++++++++
 3 files changed, 52 insertions(+)
 create mode 100644 nixos/modules/services/networking/vey-proxy.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ec6146230c8c..97207947dfb9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -51,6 +51,8 @@
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
 
+- [vey-proxy](https://github.com/VEY-OSS/vey), a forward, reverse, and transparent proxy with TLS interception and policy controls. Available as [services.vey-proxy](#opt-services.vey-proxy.instances).
+
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..a49ef8c93fea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1512,6 +1512,7 @@
   ./services/networking/v2raya.nix
   ./services/networking/vdirsyncer.nix
   ./services/networking/veilid.nix
+  ./services/networking/vey-proxy.nix
   ./services/networking/vsftpd.nix
   ./services/networking/vwifi.nix
   ./services/networking/webhook.nix
diff --git a/nixos/modules/services/networking/vey-proxy.nix b/nixos/modules/services/networking/vey-proxy.nix
new file mode 100644
index 000000000000..78fb5e798c62
--- /dev/null
+++ b/nixos/modules/services/networking/vey-proxy.nix
@@ -0,0 +1,49 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.vey-proxy;
+in
+{
+  meta.maintainers = with lib.maintainers; [ zh-jq ];
+
+  options.services.vey-proxy = {
+    package = lib.mkPackageOption pkgs "vey-proxy" { };
+
+    instances = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options.configDir = lib.mkOption {
+            type = lib.types.path;
+            description = ''
+              Configuration directory for this instance.
+              It is mounted at `/etc/vey-proxy/<name>/` and must contain `main.yaml`.
+            '';
+          };
+        }
+      );
+      default = { };
+      description = ''
+        Named vey-proxy instances.
+        Each name starts `vey-proxy@<name>.service` with this configuration directory.
+      '';
+    };
+  };
+
+  config = lib.mkIf (cfg.instances != { }) {
+    systemd.packages = [ cfg.package ];
+    systemd.targets.multi-user.wants = lib.mapAttrsToList (
+      name: _: "vey-proxy@${name}.service"
+    ) cfg.instances;
+
+    environment.etc = lib.mapAttrs' (
+      name: inst:
+      lib.nameValuePair "vey-proxy/${name}" {
+        source = inst.configDir;
+      }
+    ) cfg.instances;
+  };
+}
