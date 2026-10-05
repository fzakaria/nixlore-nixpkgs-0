From: "Nathaniel Cohen" <girdles.issues.0m@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/azure-image: add reproducible option
Date: Mon, 05 Oct 2026 21:11:28 +0000
Message-ID: <570630.patch.6393fbf637b2@nixpkgs.nixlore.dev>
In-Reply-To: <570630@nixpkgs.nixlore.dev>
References: <570630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570630/commits/6393fbf637b264b60c1b0dc83b55da21dc77d81a
X-GitHub-Login: breathe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `virtualisation.azureImage.reproducible`, off by default. It passes
`reproducible` to make-disk-image, and gives the fixed-size VHD that
this module converts in postVM a fixed footer with normaliseVhdFooter.

Azure needs a fixed-size VHD, so this module builds a raw image and
converts it itself instead of using make-disk-image's format = "vpc".

Assisted-by: Claude Code (model: Claude Opus 5.5)
---
 nixos/modules/virtualisation/azure-image.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index c3580274b4a6..5a4af6dd468d 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -68,6 +68,16 @@ in
       '';
     };
 
+    reproducible = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to build a bit-for-bit reproducible image, with a fixed VHD
+        footer. See the `reproducible` parameter of
+        {file}`nixos/lib/make-disk-image.nix`, which also explains the cost.
+      '';
+    };
+
     additionalSpace = mkOption {
       type = types.str;
       default = "512M";
@@ -92,6 +102,7 @@ in
       format = "raw";
       postVM = ''
         ${lib.getExe' pkgs.vmTools.qemu "qemu-img"} convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${config.image.fileName}
+        ${lib.optionalString cfg.reproducible "normaliseVhdFooter $out/${config.image.fileName}"}
         rm $diskImage
       ''
       + lib.optionalString (cfg.diskSize == "auto") ''
@@ -102,6 +113,7 @@ in
 
       bootSize = "${toString cfg.bootSize}M";
       partitionTableType = if (cfg.vmGeneration == "v2") then "efi" else "legacy";
+      inherit (cfg) reproducible;
 
       inherit (cfg) contents label;
       inherit (config.virtualisation) diskSize;
