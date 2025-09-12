From: "25huizengek1" <25huizengek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/eduvpn: init
Date: Fri, 12 Sep 2025 21:40:18 +0000
Message-ID: <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
In-Reply-To: <442485@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485/commits/b1119a99aa1ebe26808cf003cabcb20b8221c11e
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/eduvpn.nix             | 62 +++++++++++++++++++
 3 files changed, 65 insertions(+)
 create mode 100644 nixos/modules/programs/eduvpn.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2e73fe06aa0e..ebd781b41946 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -168,6 +168,8 @@
 
 - Added `nixos-init`, a Rust-based bashless initialization system for systemd initrd. This allows to build NixOS systems without any interpreter. Enable via `system.nixos-init.enable = true;`.
 
+- [eduVPN](https://eduvpn.org), a VPN with which you can connect to your educational institution. Available as [programs.eduvpn](#opt-programs.eduvpn.enable).
+
 - [nvme-rs](https://github.com/liberodark/nvme-rs), NVMe monitoring [services.nvme-rs](#opt-services.nvme-rs.enable).
 
 - [ringboard](https://github.com/SUPERCILEX/clipboard-history), a fast, efficient, and composable clipboard manager for Linux. Available for x11 as [services.ringboard](#opt-services.ringboard.x11.enable) and for wayland as [services.ringboard](#opt-services.ringboard.wayland.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f66d92bf6f77..afd015ac9dbf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -203,6 +203,7 @@
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
+  ./programs/eduvpn.nix
   ./programs/environment.nix
   ./programs/envision.nix
   ./programs/evince.nix
diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
new file mode 100644
index 000000000000..321a79db6865
--- /dev/null
+++ b/nixos/modules/programs/eduvpn.nix
@@ -0,0 +1,62 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.eduvpn;
+
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    mkDefault
+    mkIf
+    types
+    optionals
+    ;
+in
+{
+  options.programs.eduvpn = {
+    enable = mkEnableOption "the eduVPN client";
+    package = mkPackageOption pkgs "eduvpn-client" { };
+    openvpn = mkOption {
+      description = "OpenVPN support for eduVPN ('Institute Access')";
+      default = { };
+      type = types.submodule {
+        options = {
+          enable = mkEnableOption "OpenVPN support for eduVPN";
+          package = mkPackageOption pkgs "networkmanager-openvpn" { };
+        };
+      };
+    };
+    wireguard = mkOption {
+      description = "Wireguard support for eduVPN ('Secure Internet')";
+      default = { };
+      type = types.submodule {
+        options = {
+          enable = mkEnableOption "Wireguard support for eduVPN";
+        };
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = mkIf cfg.wireguard.enable {
+      checkReversePath = false;
+    };
+    programs.openvpn3.enable = cfg.openvpn.enable;
+    networking.networkmanager.plugins = optionals cfg.openvpn.enable [ cfg.openvpn.package ];
+
+    assertions = [
+      {
+        assertion = cfg.enable -> config.networking.networkmanager.enable;
+        message = "To enable eduVPN, your system must use NetworkManager!";
+      }
+    ];
+  };
+}
