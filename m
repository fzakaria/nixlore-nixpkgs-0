From: "Atlas Yu" <pseudoc@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-generate-config: update Intel NPU PCI IDs
Date: Tue, 04 Aug 2026 09:20:40 +0000
Message-ID: <549075.patch.e890d0032f07@nixpkgs.nixlore.dev>
In-Reply-To: <549075@nixpkgs.nixlore.dev>
References: <549075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549075/commits/e890d0032f07097fb38d6a2c6ca684d2ed7e60d5
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync the Intel NPU match list with Linux v7.1 so hardware configuration
generation enables the NPU module for Nova Lake devices.
---
 nixos/modules/installer/tools/nixos-generate-config.pl | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index 96d0d68e5c93..c441c717019e 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -206,10 +206,10 @@ sub pciCheck {
          $device eq "0x4222" || $device eq "0x4227");
 
     # Intel NPU driver
-    # list taken from linux(v6.18): drivers/accel/ivpu/ivpu_drv.h
+    # list taken from linux(v7.1): drivers/accel/ivpu/ivpu_drv.h
     if ($vendor eq "0x8086" &&
-        ($device eq "0xfd3e" || $device eq "0x7d1d" || $device eq "0xad1d" ||
-         $device eq "0x643e" || $device eq "0xb03e"))
+        ($device eq "0x7d1d" || $device eq "0xad1d" || $device eq "0x643e" ||
+         $device eq "0xb03e" || $device eq "0xfd3e" || $device eq "0xd71d"))
     {
         push @attrs, "hardware.cpu.intel.npu.enable = true;";
     }
