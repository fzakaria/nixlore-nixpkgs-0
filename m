From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/all-hardware: add xhci_pci_prom21 to default initrd modules on linux 7.2
Date: Mon, 17 Aug 2026 09:25:47 +0000
Message-ID: <553583.patch.6c4ad66e4646@nixpkgs.nixlore.dev>
In-Reply-To: <553583@nixpkgs.nixlore.dev>
References: <553583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553583/commits/6c4ad66e4646b090800551f0ec44778f309f536a
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7.2, xhci-pci defers AMD 800-series chipset xHCI controllers
(1022:43fc/43fd) to the new xhci_pci_prom21 driver and no longer binds
them itself.
---
 nixos/modules/hardware/all-hardware.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 8f6ead303c40..bf02c74c879c 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -109,6 +109,10 @@ in
       "pata_qdi"
       "pata_winbond"
     ]
+    ++ lib.optionals (lib.versionAtLeast config.boot.kernelPackages.kernel.version "7.2") [
+      # xhci-pci defers AMD 800-series chipset controllers to this driver.
+      "xhci_pci_prom21"
+    ]
     ++ lib.optionals platform.isx86 [ "vmw_balloon" ]
     ++ lib.optionals (pkgs.stdenv.hostPlatform.isi686 || pkgs.stdenv.hostPlatform.isx86_64) [
       "vmw_vmci"
