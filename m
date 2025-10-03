From: "Ratakor" <ratakor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/pmount: init module
Date: Fri, 03 Oct 2025 07:57:58 +0000
Message-ID: <448168.patch.5054f454a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/5054f454a0b4e2e9ed2ba977575a1341257e8917
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/pmount.nix             | 44 +++++++++++++++++++
 3 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/pmount.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index feed83cfc142..2c78a6d7c5a7 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -124,6 +124,8 @@
 
 - [Prometheus Storagebox Exporter](https://github.com/fleaz/prometheus-storagebox-exporter), a Prometheus exporter for Hetzner storage boxes.
 
+- [pmount](https://salsa.debian.org/debian/pmount), a tool that allows normal users to mount removable devices without requiring root privileges Available at [programs.pmount](#opt-programs.pmount.enable).
+
 - [lemurs](https://github.com/coastalwhite/lemurs), a customizable TUI display/login manager. Available at [services.displayManager.lemurs](#opt-services.displayManager.lemurs.enable).
 
 - [paisa](https://github.com/ananthakumaran/paisa), a personal finance tracker and dashboard. Available as [services.paisa](#opt-services.paisa.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50fec9688828..cda428430449 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -288,6 +288,7 @@
   ./programs/partition-manager.nix
   ./programs/pay-respects.nix
   ./programs/plotinus.nix
+  ./programs/pmount.nix
   ./programs/pqos-wrapper.nix
   ./programs/projecteur.nix
   ./programs/proxychains.nix
diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
new file mode 100644
index 000000000000..d9dc86463e14
--- /dev/null
+++ b/nixos/modules/programs/pmount.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib.options) mkEnableOption mkPackageOption;
+  inherit (lib.modules) mkIf;
+  inherit (lib.meta) getExe';
+
+  cfg = config.programs.pmount;
+
+  mkSetuidWrapper = package: command: {
+    setuid = true;
+    owner = "root";
+    group = "root";
+    source = getExe' package command;
+  };
+in
+{
+  options.programs.pmount = {
+    enable = mkEnableOption ''
+      pmount, a tool that allows normal users to mount removable devices
+      without requiring root privileges
+    '';
+
+    package = mkPackageOption pkgs "pmount" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.wrappers = {
+      pmount = mkSetuidWrapper cfg.package "pmount";
+      pumount = mkSetuidWrapper cfg.package "pumount";
+    };
+
+    systemd.tmpfiles.rules = [
+      "d /media - root root - -"
+    ];
+  };
+}
