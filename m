From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Tue, 02 Sep 2025 19:51:34 +0000
Message-ID: <439700.patch.c7201c3be3c0@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700/commits/c7201c3be3c01af87c99770bbf05d4bef5cc435e
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 23 +++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index ad8dc763570d..587eca8efa5c 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -17,6 +17,7 @@ let
       image,
       params,
       initrd,
+      devicetree,
     }:
     ''
       menuentry '${name}' --class ${class} {
@@ -25,6 +26,11 @@ let
 
         linux ${image} \''${isoboot} ${params}
         initrd ${initrd}
+    ''
+    + lib.optionalString (devicetree != null) ''
+      devicetree ${devicetree}
+    ''
+    + ''
       }
     '';
 
@@ -48,6 +54,11 @@ let
         image = "/boot/${cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile}";
         initrd = "/boot/${cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile}";
         class = "installer";
+        devicetree =
+          if cfg.boot.loader.efi.installDeviceTree then
+            "/boot/${cfg.hardware.deviceTree.package}/${cfg.hardware.deviceTree.name}"
+          else
+            null;
       };
     in
     ''
@@ -491,7 +502,7 @@ let
       ''
         mkdir ./contents && cd ./contents
         mkdir -p ./EFI/BOOT
-        cp -rp "${efiDir}"/EFI/BOOT/{grub.cfg,*.EFI,*.efi} ./EFI/BOOT
+        cp -rp "${efiDir}"/EFI/BOOT/{grub.cfg,*.EFI,*.efi,*.dtb} ./EFI/BOOT
 
         # Rewrite dates for everything in the FS
         find . -exec touch --date=2000-01-01 {} +
@@ -950,7 +961,7 @@ in
       let
         cfgFiles =
           cfg:
-          lib.optionals cfg.isoImage.showConfiguration ([
+          lib.optionals cfg.isoImage.showConfiguration [
             {
               source = cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
               target = "/boot/" + cfg.boot.kernelPackages.kernel + "/" + cfg.system.boot.loader.kernelFile;
@@ -959,7 +970,13 @@ in
               source = cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
               target = "/boot/" + cfg.system.build.initialRamdisk + "/" + cfg.system.boot.loader.initrdFile;
             }
-          ])
+          ]
+          ++ lib.optionals cfg.boot.loader.efi.installDeviceTree [
+            {
+              source = "${cfg.hardware.deviceTree.package}/${cfg.hardware.deviceTree.name}";
+              target = "/boot/${cfg.hardware.deviceTree.package}/${cfg.hardware.deviceTree.name}";
+            }
+          ]
           ++ lib.concatLists (
             lib.mapAttrsToList (_: { configuration, ... }: cfgFiles configuration) cfg.specialisation
           );
