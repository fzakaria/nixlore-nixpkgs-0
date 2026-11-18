From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/amazon-image: record the disk format in image-info.json
Date: Wed, 18 Nov 2026 02:37:02 +0000
Message-ID: <589731.patch.3d6ebbabc423@nixpkgs.nixlore.dev>
In-Reply-To: <589731@nixpkgs.nixlore.dev>
References: <589731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589731/commits/3d6ebbabc423973ee1b3b1d44e536df7a6e80a58
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploaders can import the image without guessing its format.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 11 +++++++++++
 nixos/tests/ec2-image.nix                      |  1 +
 2 files changed, 12 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e49191bbcb1b..e4a7e969db2d 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -61,6 +61,15 @@ let
 
   autoSize = config.virtualisation.diskSize == "auto";
 
+  # The format name that AWS ImportSnapshot uses.
+  diskFormat =
+    {
+      raw = "RAW";
+      vpc = "VHD";
+      qcow2 = "QCOW2";
+    }
+    .${cfg.format};
+
   amazonImage = config.image.repart.image.overrideAttrs (previousAttrs: {
     nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
       pkgs.buildPackages.bubblewrap
@@ -157,12 +166,14 @@ let
         --arg system ${lib.escapeShellArg pkgs.stdenv.hostPlatform.system} \
         --arg logical_bytes "$logicalBytes" \
         --arg boot_mode "${bootMode}" \
+        --arg format ${diskFormat} \
         --arg file "$image" \
         '{}
          | .label = $system_version
          | .boot_mode = $boot_mode
          | .system = $system
          | .logical_bytes = $logical_bytes
+         | .format = $format
          | .file = $file
          | .disks.root.logical_bytes = $logical_bytes
          | .disks.root.file = $file
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index f0906d1e70ed..870d1d785ab3 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -339,6 +339,7 @@ in
                   image_info = json.load(f)
               assert isinstance(image_info["logical_bytes"], str), image_info
               assert image_info["disks"]["root"]["logical_bytes"] == image_info["logical_bytes"], image_info
+              assert image_info["format"] == "QCOW2", image_info
               with open(f"{nix_support}/register-image.json") as f:
                   args = json.load(f)
               expected = json.loads('${builtins.toJSON expectedRegisterImage}')
