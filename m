From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/kernel: add xhci_pci_prom21 to default initrd modules on linux 7.2
Date: Mon, 17 Aug 2026 11:21:41 +0000
Message-ID: <553625.patch.dc354d61461d@nixpkgs.nixlore.dev>
In-Reply-To: <553625@nixpkgs.nixlore.dev>
References: <553625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553625/commits/dc354d61461dd3b26c93f9678404ca611efbf71e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7.2, xhci-pci defers AMD 800-series chipset xHCI controllers
(1022:43fc/43fd) to the new xhci_pci_prom21 driver and no longer binds
them itself.

(cherry picked from commit 5c6681a09d4c2eaad013cbc4b3c98d8c8ad14caf)
---
 nixos/modules/system/boot/kernel.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9f05ac0ccd2e..15ba13ed6ff1 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -370,6 +370,10 @@ in
           "hid_corsair"
 
         ]
+        ++ optionals (versionAtLeast kernel.version "7.2") [
+          # xhci-pci defers AMD 800-series chipset controllers to this driver.
+          "xhci_pci_prom21"
+        ]
         ++ optionals pkgs.stdenv.hostPlatform.isx86 [
           # Misc. x86 keyboard stuff.
           "pcips2"
