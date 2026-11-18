From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/amazon-image: type registerImage's image arguments
Date: Wed, 18 Nov 2026 02:37:03 +0000
Message-ID: <589731.patch.2ea0dfe5723b@nixpkgs.nixlore.dev>
In-Reply-To: <589731@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731/commits/2ea0dfe5723b68c6aacce53b68f3dac3e03a5331
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With BootMode as an option, ec2.bootMode can be renamed or removed
later.

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 57 +++++++++++++++----
 1 file changed, 46 insertions(+), 11 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e4a7e969db2d..24fbdffc3897 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -301,6 +301,51 @@ in
               '';
             };
 
+            Architecture = mkOption {
+              type = types.enum [
+                "i386"
+                "x86_64"
+                "arm64"
+                "x86_64_mac"
+                "arm64_mac"
+              ];
+              default = pkgs.stdenv.hostPlatform.linuxArch;
+              defaultText = literalExpression "pkgs.stdenv.hostPlatform.linuxArch";
+              description = "Architecture of the image.";
+            };
+
+            BootMode = mkOption {
+              type = types.enum [
+                "legacy-bios"
+                "uefi"
+                "uefi-preferred"
+              ];
+              default = bootMode;
+              defaultText = literalExpression "config.ec2.bootMode";
+              description = "How instances boot the image.";
+            };
+
+            VirtualizationType = mkOption {
+              type = types.enum [
+                "hvm"
+                "paravirtual"
+              ];
+              default = "hvm";
+              description = "Virtualization type of instances.";
+            };
+
+            EnaSupport = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Whether instances use the Elastic Network Adapter.";
+            };
+
+            SriovNetSupport = mkOption {
+              type = types.nullOr (types.enum [ "simple" ]);
+              default = "simple";
+              description = "Set to `null` to turn off enhanced networking with the Intel 82599 VF interface.";
+            };
+
             ImdsSupport = mkOption {
               type = types.nullOr (types.enum [ "v2.0" ]);
               default = "v2.0";
@@ -323,9 +368,7 @@ in
         Arguments to [RegisterImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RegisterImage.html)
         for AMI uploaders such as [NixOS/amis](https://github.com/NixOS/amis),
         written to {file}`nix-support/register-image.json`. The uploader adds
-        `Name`, the image's snapshot and tags. The module sets `Architecture`,
-        `BootMode`, `VirtualizationType`, `EnaSupport` and `SriovNetSupport` to
-        match the image. `null` leaves an argument out.
+        `Name`, the image's snapshot and tags. `null` leaves an argument out.
       '';
       example = literalExpression ''
         {
@@ -372,14 +415,6 @@ in
       }
     ];
 
-    amazonImage.registerImage = {
-      Architecture = pkgs.stdenv.hostPlatform.linuxArch;
-      BootMode = bootMode;
-      VirtualizationType = "hvm";
-      EnaSupport = true;
-      SriovNetSupport = "simple";
-    };
-
     ec2.bootMode = mkDefault (if config.ec2.efi then "uefi" else "uefi-preferred");
     # systemd-boot can't boot legacy BIOS.
     boot.loader.systemd-boot.enable = mkDefault (bootMode == "uefi");
