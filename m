From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] nixos/amazon-image: map the architecture to RegisterImage's names
Date: Thu, 19 Nov 2026 21:21:50 +0000
Message-ID: <590611.patch.9ea821f205a0@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/9ea821f205a02cbc85309821911435982a7a4029
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazon images only exist for x86_64 and aarch64. linuxArch would pass
names such as "riscv" to RegisterImage, which rejects them.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 433563ee16c5..432f444cfc00 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -17,6 +17,14 @@ let
     ;
   inherit (lib.options) literalExpression;
   cfg = config.amazonImage;
+  # RegisterImage's names for the architectures EC2 runs.
+  architecture =
+    if pkgs.stdenv.hostPlatform.isx86_64 then
+      "x86_64"
+    else if pkgs.stdenv.hostPlatform.isAarch64 then
+      "arm64"
+    else
+      null;
   jsonFormat = pkgs.formats.json { };
   inherit (config.ec2) bootMode;
   inherit (config.boot.loader) efi limine;
@@ -416,8 +424,8 @@ in
                 "x86_64_mac"
                 "arm64_mac"
               ];
-              default = pkgs.stdenv.hostPlatform.linuxArch;
-              defaultText = literalExpression "pkgs.stdenv.hostPlatform.linuxArch";
+              default = architecture;
+              defaultText = lib.literalMD ''`"x86_64"` or `"arm64"`, matching the image'';
               description = "Architecture of the image.";
             };
 
@@ -504,6 +512,10 @@ in
     image.extension = if cfg.format == "vpc" then "vhd" else cfg.format;
 
     assertions = [
+      {
+        assertion = architecture != null;
+        message = "amazonImage only builds x86_64 and aarch64 images, not ${pkgs.stdenv.hostPlatform.system}. RegisterImage rejects some other architecture names, such as riscv64's \"riscv\".";
+      }
       {
         assertion = readOnlyStore -> !(config.nix.gc.automatic || config.nix.optimise.automatic);
         message = "nix.gc.automatic and nix.optimise.automatic need a writable Nix store, but amazonImage.store = \"erofs\" makes it read-only.";
