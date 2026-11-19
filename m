From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] nixos/amazon-image: register hybrid images with any boot mode
Date: Thu, 19 Nov 2026 21:21:49 +0000
Message-ID: <590611.patch.73ac20aac386@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/73ac20aac38621755e26c6cb715832f27bef6189
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hybrid image can then be registered as UEFI-only, so it never falls
back to legacy BIOS and loses UEFI-only features such as Secure Boot.

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 46404fad8f13..433563ee16c5 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -429,7 +429,11 @@ in
               ];
               default = bootMode;
               defaultText = literalExpression "config.ec2.bootMode";
-              description = "How instances boot the image.";
+              description = ''
+                How instances boot the image. Only an image built with
+                `ec2.bootMode = "uefi-preferred"` can be registered with another
+                `BootMode`.
+              '';
             };
 
             VirtualizationType = mkOption {
@@ -464,7 +468,7 @@ in
               default = null;
               description = ''
                 Set to `"v2.0"` to give instances a NitroTPM. Requires
-                `ec2.bootMode = "uefi"` or `"uefi-preferred"`.
+                `BootMode = "uefi"` or `"uefi-preferred"`.
               '';
             };
           };
@@ -526,8 +530,20 @@ in
         message = "The Amazon image boots with systemd-boot or Limine.";
       }
       {
-        assertion = cfg.registerImage.TpmSupport != null -> bootMode != "legacy-bios";
-        message = "amazonImage.registerImage.TpmSupport requires ec2.bootMode = \"uefi\" or \"uefi-preferred\".";
+        assertion = cfg.registerImage.TpmSupport != null -> cfg.registerImage.BootMode != "legacy-bios";
+        message = "amazonImage.registerImage.TpmSupport requires amazonImage.registerImage.BootMode = \"uefi\" or \"uefi-preferred\".";
+      }
+      {
+        # A hybrid image boots either way. The others boot only their own way.
+        assertion =
+          cfg.registerImage.BootMode == bootMode
+          ||
+            bootMode == "uefi-preferred"
+            && lib.elem cfg.registerImage.BootMode [
+              "legacy-bios"
+              "uefi"
+            ];
+        message = "amazonImage.registerImage.BootMode = \"${toString cfg.registerImage.BootMode}\" can't boot an image built with ec2.bootMode = \"${bootMode}\".";
       }
       {
         assertion =
