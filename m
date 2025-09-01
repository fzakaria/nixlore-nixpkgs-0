From: "Lars-dev-Linux" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: add assertion to prevent duplicate VLAN MAC addresses
Date: Mon, 01 Sep 2025 18:23:06 +0000
Message-ID: <439279.patch.480d1a0bad7e@nixpkgs.nixlore.dev>
In-Reply-To: <439279@nixpkgs.nixlore.dev>
References: <439279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439279/commits/480d1a0bad7eaeb75d1cf5c7f46ad5f5e2df060e
X-GitHub-Login: larsjohnsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When multiple network interfaces are configured with the same VLAN ID, they receive identical MAC addresses, causing network issues in some testing scenarios. This assertion prevents such configurations from being created by checking that all VLAN IDs are unique across interfaces.
---
 nixos/modules/virtualisation/qemu-vm.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a35b9101c3d4..22f9da88b539 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -1172,6 +1172,25 @@ in
             Please enable it in your configuration.
           '';
         }
+        {
+          assertion =
+            let
+              vlans = cfg.vlans ++ (lib.mapAttrsToList (_: v: v.vlan) cfg.interfaces);
+              uniqueVlans = lib.unique vlans;
+            in
+            lib.length vlans == lib.length uniqueVlans;
+          message = ''
+            Multiple interfaces cannot have the same VLAN property on a single machine.
+            This would result in duplicate MAC addresses, causing network issues.
+
+            Current interface VLAN properties:
+            ${lib.concatStringsSep "\n" (
+              lib.mapAttrsToList (name: iface: "  ${name}.vlan = ${toString iface.vlan}") cfg.interfaces
+            )}
+
+            Please use unique VLAN values for each interface.
+          '';
+        }
       ];
 
     warnings = optional (cfg.directBoot.enable && cfg.useBootLoader) ''
