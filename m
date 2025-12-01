From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/facter: fix ipu6 kernel version warning condition
Date: Mon, 01 Dec 2025 13:08:06 +0000
Message-ID: <466808.patch.a7af30e32e2a@nixpkgs.nixlore.dev>
In-Reply-To: <466808@nixpkgs.nixlore.dev>
References: <466808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466808/commits/a7af30e32e2a258558fd679e14a1aa38023b5fcf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suspension/shutdown regression affects kernel 6.16 and later, not
just 6.16 specifically. Use versionAtLeast instead of equality check.

Also fix issue reference (372 was a separate issue) and typo.
---
 nixos/modules/hardware/facter/camera/ipu6.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
index 6acb5d597051..5319d8bf3d49 100644
--- a/nixos/modules/hardware/facter/camera/ipu6.nix
+++ b/nixos/modules/hardware/facter/camera/ipu6.nix
@@ -104,12 +104,12 @@ in
 
   config.warnings =
     let
-      isKernel6_16 = config.boot.kernelPackages.kernel.version == "6.16";
+      isKernel6_16OrLater = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.16";
       inherit (detected.camera) ipu6;
     in
-    lib.optional (isKernel6_16 && ipu6.enable) ''
-      A regression bug can occur when combining ipu6 with kernel version 6.16.
-      This will most likely prevent your system from properely suspending or shutting down.
-      For more information see: https://github.com/intel/ipu6-drivers/issues/372
+    lib.optional (isKernel6_16OrLater && ipu6.enable) ''
+      A regression bug can occur when combining ipu6 with kernel version 6.16 or later.
+      This will most likely prevent your system from properly suspending or shutting down.
+      For more information see: https://github.com/intel/ipu6-drivers/issues/381
     '';
 }
