From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/proton-vpn: init
Date: Mon, 16 Nov 2026 19:39:45 +0000
Message-ID: <589141.patch.8ddf6a95fdfe@nixpkgs.nixlore.dev>
In-Reply-To: <589141@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141/commits/8ddf6a95fdfefd3b2ebd6d56f068c3399f5c11ef
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/modules/module-list.nix         |   1 +
 nixos/modules/programs/proton-vpn.nix | 106 ++++++++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/programs/proton-vpn.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f8cd9a19b488..1da7a66ba71d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -316,6 +316,7 @@
   ./programs/plotinus.nix
   ./programs/pmount.nix
   ./programs/projecteur.nix
+  ./programs/proton-vpn.nix
   ./programs/proxychains.nix
   ./programs/pulseview.nix
   ./programs/qdmr.nix
diff --git a/nixos/modules/programs/proton-vpn.nix b/nixos/modules/programs/proton-vpn.nix
new file mode 100644
index 000000000000..71e12b0fdbb3
--- /dev/null
+++ b/nixos/modules/programs/proton-vpn.nix
@@ -0,0 +1,106 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.proton-vpn;
+  apiPackage = pkgs.python3Packages.proton-vpn-api-core;
+  daemonPackage = pkgs.python3Packages.proton-vpn-daemon;
+  kernel = config.boot.kernelPackages.kernel;
+  kernelDir = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+  kernelHeaders = pkgs.symlinkJoin {
+    name = "proton-vpn-kernel-headers-${kernel.modDirVersion}";
+    # BCC expects a single tree containing both generated and source headers.
+    paths = [
+      "${kernelDir}/build"
+      "${kernelDir}/source"
+    ];
+  };
+in
+{
+  options.programs.proton-vpn = {
+    gui = {
+      enable = lib.mkEnableOption "Proton VPN GUI";
+      package = lib.mkPackageOption pkgs "proton-vpn" { } // {
+        default = pkgs.proton-vpn.override {
+          withSplitTunneling = cfg.splitTunneling.enable;
+        };
+        defaultText = lib.literalExpression ''
+          pkgs.proton-vpn.override {
+            withSplitTunneling = config.programs.proton-vpn.splitTunneling.enable;
+          }
+        '';
+      };
+    };
+
+    protonProtocols.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = cfg.gui.enable;
+      defaultText = lib.literalExpression "config.programs.proton-vpn.gui.enable";
+      description = ''
+        Whether to register the Proton NetworkManager plugin for Stealth and
+        Smart Protocol. Requires the GUI, as the CLI does not currently support
+        these protocols.
+      '';
+    };
+
+    splitTunneling.enable = lib.mkOption {
+      type = lib.types.bool;
+      default = cfg.gui.enable;
+      defaultText = lib.literalExpression "config.programs.proton-vpn.gui.enable";
+      description = ''
+        Whether to enable the privileged split tunneling daemon, which uses BCC
+        and matching kernel headers to load eBPF programs. Requires the GUI,
+        as the CLI does not currently support split tunneling.
+      '';
+    };
+
+    cli = {
+      enable = lib.mkEnableOption "Proton VPN CLI";
+      package = lib.mkPackageOption pkgs "proton-vpn-cli" { };
+    };
+  };
+
+  config = lib.mkMerge [
+    {
+      assertions = [
+        {
+          assertion = cfg.protonProtocols.enable -> cfg.gui.enable;
+          message = "programs.proton-vpn.protonProtocols.enable requires programs.proton-vpn.gui.enable, because the CLI does not currently support Stealth or Smart Protocol.";
+        }
+        {
+          assertion = cfg.splitTunneling.enable -> cfg.gui.enable;
+          message = "programs.proton-vpn.splitTunneling.enable requires programs.proton-vpn.gui.enable, because the CLI does not currently support split tunneling.";
+        }
+      ];
+    }
+    (lib.mkIf (cfg.gui.enable || cfg.cli.enable) (
+      lib.mkMerge [
+        {
+          environment.systemPackages =
+            lib.optional cfg.gui.enable cfg.gui.package ++ lib.optional cfg.cli.enable cfg.cli.package;
+
+          networking.networkmanager.enable = lib.mkDefault true;
+        }
+
+        (lib.mkIf cfg.protonProtocols.enable {
+          networking.networkmanager.plugins = [ apiPackage ];
+        })
+
+        (lib.mkIf cfg.splitTunneling.enable {
+          services.dbus.packages = [ daemonPackage ];
+          systemd.packages = [ daemonPackage ];
+          systemd.services."me.proton.vpn.split_tunneling" = {
+            wantedBy = [ "multi-user.target" ];
+            path = [ pkgs.kmod ];
+            environment.BCC_KERNEL_SOURCE = "${kernelHeaders}";
+          };
+        })
+      ]
+    ))
+  ];
+
+  meta.maintainers = with lib.maintainers; [ schembriaiden ];
+}
