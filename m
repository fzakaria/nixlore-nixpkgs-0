From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/incus/virtual-machine: add repart image
Date: Sun, 06 Sep 2026 16:47:52 +0000
Message-ID: <560600.patch.cbcbfeb169ca@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600/commits/cbcbfeb169caab7da8b26edd141d03fee1452ddd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI Codex GPT-5.6 Terra
---
 .../virtualisation/incus-virtual-machine.nix  | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index d714b7fdc36c..2cf4cff8bce3 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -14,6 +14,7 @@ in
   };
 
   imports = [
+    ../image/repart.nix
     ./lxc-instance-common.nix
 
     ../profiles/qemu-guest.nix
@@ -28,6 +29,50 @@ in
       copyChannel = config.system.installer.channel.enable;
     };
 
+    system.build.repartImage = config.image.repart.image.overrideAttrs (previousAttrs: {
+      nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [ pkgs.qemu-utils ];
+      postBuild = ''
+        qemu-img convert -f raw -O qcow2 -c ${config.image.baseName}.raw ${config.image.baseName}.qcow2
+        rm ${config.image.baseName}.raw
+      '';
+    });
+
+    image.repart = {
+      name = "nixos";
+      version = null;
+      sectorSize = 512;
+      compression.enable = false;
+      partitions = {
+        esp = {
+          contents =
+            let
+              efiArch = pkgs.stdenv.hostPlatform.efiArch;
+            in
+            {
+              "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
+                "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+              "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
+                "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+            };
+          repartConfig = {
+            Type = "esp";
+            Format = "vfat";
+            Label = "ESP";
+            SizeMinBytes = if pkgs.stdenv.hostPlatform.isx86_64 then "64M" else "96M";
+          };
+        };
+        root = {
+          storePaths = [ config.system.build.toplevel ];
+          repartConfig = {
+            Type = "root";
+            Format = "ext4";
+            Label = "nixos";
+            Minimize = "guess";
+          };
+        };
+      };
+    };
+
     fileSystems = {
       "/" = {
         device = "/dev/disk/by-label/nixos";
