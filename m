From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/incus/virtual-machine: pad disk image and increase ESP
Date: Sun, 06 Sep 2026 16:47:53 +0000
Message-ID: <560600.patch.f0c5baaa991c@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600/commits/f0c5baaa991cad7838b6c4aed560b9180d4faeb9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI Codex GPT-5.6 Terra
---
 .../virtualisation/incus-virtual-machine.nix  | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index 2cf4cff8bce3..f8219d5b8813 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -7,6 +7,8 @@
 
 let
   serialDevice = if pkgs.stdenv.hostPlatform.isx86 then "ttyS0" else "ttyAMA0";
+
+  efiArch = pkgs.stdenv.hostPlatform.efiArch;
 in
 {
   meta = {
@@ -44,21 +46,18 @@ in
       compression.enable = false;
       partitions = {
         esp = {
-          contents =
-            let
-              efiArch = pkgs.stdenv.hostPlatform.efiArch;
-            in
-            {
-              "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
-                "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
-              "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
-                "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
-            };
+          contents = {
+            "/EFI/BOOT/BOOT${lib.toUpper efiArch}.EFI".source =
+              "${config.systemd.package}/lib/systemd/boot/efi/systemd-boot${efiArch}.efi";
+            "/EFI/Linux/${config.system.boot.loader.ukiFile}".source =
+              "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
+          };
+
           repartConfig = {
             Type = "esp";
             Format = "vfat";
             Label = "ESP";
-            SizeMinBytes = if pkgs.stdenv.hostPlatform.isx86_64 then "64M" else "96M";
+            SizeMinBytes = "256M";
           };
         };
         root = {
@@ -68,6 +67,7 @@ in
             Format = "ext4";
             Label = "nixos";
             Minimize = "guess";
+            PaddingMinBytes = "512M";
           };
         };
       };
