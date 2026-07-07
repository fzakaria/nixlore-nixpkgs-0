From: "Fabian Haas" <29468630+hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipu6: Update regression bug warning
Date: Tue, 07 Jul 2026 20:24:46 +0000
Message-ID: <539375.patch.1e3b4f1a4970@nixpkgs.nixlore.dev>
In-Reply-To: <539375@nixpkgs.nixlore.dev>
References: <539375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539375/commits/1e3b4f1a497083b5c0d54dc4e2a35e60a96b1998
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only show the warning for kernel versions 6.16 and 6.17, as the
regression bug no longer occurs in later versions.

Additionally, narrow the warning's precondition: it now triggers only
when the problematic driver implementation is actually active, rather
than whenever matching hardware is detected by NixOS Facter.
---
 nixos/modules/hardware/facter/camera/ipu6.nix | 11 -----------
 nixos/modules/hardware/video/webcam/ipu6.nix  | 11 +++++++++++
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
index 799c22188824..b2843a3c68a0 100644
--- a/nixos/modules/hardware/facter/camera/ipu6.nix
+++ b/nixos/modules/hardware/facter/camera/ipu6.nix
@@ -101,15 +101,4 @@ in
       else
         throw "Unexpected CPU generation for ipu6 detected.";
   };
-
-  config.warnings =
-    let
-      isKernel6_16OrLater = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.16";
-      inherit (detected.camera) ipu6;
-    in
-    lib.optional (isKernel6_16OrLater && ipu6.enable) ''
-      A regression bug can occur when combining ipu6 with kernel version 6.16 or later.
-      This will most likely prevent your system from properly suspending or shutting down.
-      For more information see: https://github.com/intel/ipu6-drivers/issues/381
-    '';
 }
diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index 93f187e4e57b..6b4866184d6e 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -128,5 +128,16 @@ in
       '';
     };
 
+    warnings =
+      let
+        inherit (config.boot.kernelPackages) kernel;
+        isKernel6_16OrLater = lib.versionAtLeast kernel.version "6.16";
+        isKernel6_18OrLater = lib.versionAtLeast kernel.version "6.18";
+      in
+      lib.optional (isKernel6_16OrLater && !isKernel6_18OrLater) ''
+        A regression bug can occur when combining ipu6 with kernel version 6.16 or 6.17.
+        This will most likely prevent your system from properly suspending or shutting down.
+        For more information see: https://github.com/intel/ipu6-drivers/issues/381
+      '';
   };
 }
