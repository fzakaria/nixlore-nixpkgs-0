From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sd-image: add type and improve postBuildCommands description
Date: Wed, 18 Mar 2026 22:13:13 +0000
Message-ID: <501160.patch.2e7d15303cd9@nixpkgs.nixlore.dev>
In-Reply-To: <501160@nixpkgs.nixlore.dev>
References: <501160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501160/commits/2e7d15303cd9f208ac698a0ea25c7be056e38c89
X-GitHub-Login: TanelDettenborn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option was missing a type declaration. Use types.lines so multiple
modules can contribute commands that get merged with newlines.

While at it, document the $img shell variable so users do not have to
read the module source to discover it.
---
 nixos/modules/installer/sd-card/sd-image.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index b3251f9c6e1d..223961228ba5 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -180,11 +180,16 @@ in
     };
 
     postBuildCommands = mkOption {
+      type = types.lines;
       example = literalExpression "'' dd if=\${pkgs.myBootLoader}/SPL of=$img bs=1024 seek=1 conv=notrunc ''";
       default = "";
       description = ''
-        Shell commands to run after the image is built.
-        Can be used for boards requiring to dd u-boot SPL before actual partitions.
+        Shell commands to run after the SD image has been assembled.
+
+        The path to the image is available in the {var}`img` shell
+        variable. This hook is typically used for boards that require
+        writing a bootloader (such as u-boot SPL) to a fixed offset
+        before the first partition.
       '';
     };
 
