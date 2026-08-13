From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qemu-vm: drop useSecureBoot, always use OVMFFull
Date: Thu, 13 Aug 2026 22:43:56 +0000
Message-ID: <552462.patch.4cdf6cae6f4f@nixpkgs.nixlore.dev>
In-Reply-To: <552462@nixpkgs.nixlore.dev>
References: <552462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552462/commits/4cdf6cae6f4f221120ae97843b13385ab98f4c14
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not reason to build an extra variant of OVMF only to get Secure
Boot support. We can just use the already built OVMFFull. Since
useSecureBoot is now no-op, it is also removed.
---
 nixos/modules/virtualisation/qemu-vm.nix | 25 +++++-------------------
 nixos/tests/limine/secure-boot.nix       |  2 --
 nixos/tests/systemd-boot.nix             |  1 -
 3 files changed, 5 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 59645757575f..a88497b6e33c 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -431,6 +431,10 @@ in
       ]
       "Boot device is always persisted if you use a bootloader through the root disk image ; if this does not work for your usecase, please examine carefully what `virtualisation.{bootDevice, rootDevice, bootPartition}` options offer you and open an issue explaining your need.`"
     )
+    (mkRemovedOptionModule [
+      "virtualisation"
+      "useSecureBoot"
+    ] "The default OVMF now always supports Secure Boot.")
   ];
 
   options = {
@@ -997,18 +1001,7 @@ in
     };
 
     virtualisation.efi = {
-      OVMF = mkOption {
-        type = types.package;
-        default =
-          (pkgs.OVMF.override {
-            secureBoot = cfg.useSecureBoot;
-          }).fd;
-        defaultText = ''
-          (pkgs.OVMF.override {
-                    secureBoot = cfg.useSecureBoot;
-                  }).fd'';
-        description = "OVMF firmware package, defaults to OVMF configured with secure boot if needed.";
-      };
+      OVMF = lib.mkPackageOption pkgs "OVMFFull" { };
 
       firmware = mkOption {
         type = types.path;
@@ -1099,14 +1092,6 @@ in
       '';
     };
 
-    virtualisation.useSecureBoot = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enable Secure Boot support in the EFI firmware.
-      '';
-    };
-
     virtualisation.bios = mkOption {
       type = types.nullOr types.package;
       default = null;
diff --git a/nixos/tests/limine/secure-boot.nix b/nixos/tests/limine/secure-boot.nix
index 798b200dee32..3e29788bc3b8 100644
--- a/nixos/tests/limine/secure-boot.nix
+++ b/nixos/tests/limine/secure-boot.nix
@@ -15,8 +15,6 @@
     {
       virtualisation.useBootLoader = true;
       virtualisation.useEFIBoot = true;
-      virtualisation.useSecureBoot = true;
-      virtualisation.efi.OVMF = pkgs.OVMFFull.fd;
       virtualisation.efi.keepVariables = true;
 
       boot.loader.efi.canTouchEfiVariables = true;
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 020644db86a8..2fd9adc7d9b9 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -288,7 +288,6 @@ in
         {
           imports = [ common ];
           environment.systemPackages = [ pkgs.sbctl ];
-          virtualisation.useSecureBoot = true;
         };
 
       testScript =
