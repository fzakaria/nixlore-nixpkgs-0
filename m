From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Fix booting under qemu's IBM pSeries emulation
Date: Tue, 01 Sep 2026 22:54:57 +0000
Message-ID: <558934.patch.ac1a44d3b271@nixpkgs.nixlore.dev>
In-Reply-To: <558934@nixpkgs.nixlore.dev>
References: <558934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558934/commits/ac1a44d3b2717841272961277550f8d4d51f654d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'qemu-system-ppc64 -machine pseries,x-vof=off' configures qemu to emulate an IBM pSeries machine with Slimline Open Firmware.
By default, drives in that mode will be attached via IBM's Virtual SCSI interface, which requires the 'ibmvscsi' kernel module
to be usable.

To make 'ibmvscsi' available during stage 1 of booting, build it into the kernel. The same was done with IDE support, for booting
on Power Macintosh G5s with an IDE-attached optical drive.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0f4102740f91..68c38328ed98 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1213,6 +1213,9 @@ let
         SCSI_LOWLEVEL_PCMCIA = yes;
         SCSI_SAS_ATA = yes; # added to enable detection of hard drive
 
+        # Required for booting our ISO in qemu's IBM pSeries machine emulation mode via '-cdrom'.
+        SCSI_IBMVSCSI = lib.mkIf (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) yes;
+
         SPI = yes; # needed for many devices
         SPI_MASTER = yes;
 
