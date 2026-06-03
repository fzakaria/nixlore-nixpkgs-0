From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/all-hardware: Enable of_pmem/nd_pmem for U-Boot netinst
Date: Wed, 03 Jun 2026 07:34:39 +0000
Message-ID: <527458.patch.61c233075252@nixpkgs.nixlore.dev>
In-Reply-To: <527458@nixpkgs.nixlore.dev>
References: <527458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527458/commits/61c233075252c0ed87f651ed154ae9d189a25d67
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have enough RAM to put an entire installation ISO into RAM, and
with a cooperative enough U-Boot, you can load an ISO as a "netinst"
image into RAM and boot into it.

This requires the of_pmem and nd_pmem drivers in Linux, so add them into
hardware.enableAllHardware to enable this for NixOS.

See https://docs.u-boot.org/en/stable/develop/uefi/uefi.html#uefi-http-boot-using-the-legacy-tcp-stack
---
 nixos/modules/hardware/all-hardware.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index b8e364e430d1..46df95dd143f 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -167,6 +167,13 @@ in
       # Misc "weak" dependencies
       "analogix-dp"
       "analogix-anx6345" # For DP or eDP (e.g. integrated display)
+    ]
+    ++ lib.optionals pkgs.stdenv.hostPlatform.is64bit [
+      # (In the kernel config, LIBNVDIMM requires PHYS_ADDR_T_64BIT, which is not *exactly* is64bit but close enough.)
+      # Enables use of NixOS as U-Boot netinst images, which uses fake "pmem" block devices.
+      # See https://docs.u-boot.org/en/stable/develop/uefi/uefi.html#uefi-http-boot-using-the-legacy-tcp-stack
+      "of_pmem"
+      "nd_pmem"
     ];
 
     # Include lots of firmware.
