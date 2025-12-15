From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware: always add renesas kernel module to initrd
Date: Mon, 15 Dec 2025 18:58:47 +0000
Message-ID: <471101.patch.e4b9fd3714c0@nixpkgs.nixlore.dev>
In-Reply-To: <471101@nixpkgs.nixlore.dev>
References: <471101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471101/commits/e4b9fd3714c0326a5929a7037f1fecf53384771a
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renesas controllers are used on Dell x86 servers to mount virtual media through iDRAC
---
 nixos/modules/hardware/all-hardware.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 7e67cd7d43fe..83965933172e 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -81,6 +81,7 @@ in
       # USB support, especially for booting from USB CD-ROM
       # drives.
       "uas"
+      "xhci-pci-renesas"
 
       # SD cards.
       "sdhci_pci"
@@ -156,9 +157,6 @@ in
       "pinctrl-axp209"
       "mp8859"
 
-      # USB drivers
-      "xhci-pci-renesas"
-
       # Reset controllers
       "reset-raspberrypi" # Triggers USB chip firmware load.
 
