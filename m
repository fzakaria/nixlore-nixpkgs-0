From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/all-hardware: add xhci_pci_prom21 to default initrd modules on linux 7.2
Date: Mon, 17 Aug 2026 11:21:42 +0000
Message-ID: <553625.patch.e481d4e532b9@nixpkgs.nixlore.dev>
In-Reply-To: <553625@nixpkgs.nixlore.dev>
References: <553625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553625/commits/e481d4e532b9b0222b917c13f8145d3252cc9abc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7.2, xhci-pci defers AMD 800-series chipset xHCI controllers
(1022:43fc/43fd) to the new xhci_pci_prom21 driver and no longer binds
them itself.

(cherry picked from commit 6c4ad66e4646b090800551f0ec44778f309f536a)
---
 nixos/modules/hardware/all-hardware.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index b8e364e430d1..38a5a7d67bae 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -108,6 +108,10 @@ in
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
