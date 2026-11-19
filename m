From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/amazon-image: document image-info.json's partitions
Date: Thu, 19 Nov 2026 21:21:48 +0000
Message-ID: <590611.patch.d158527b4239@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/d158527b4239e5e9770b6fb313aa8778261f4805
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/maintainers/scripts/ec2/README.md | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/README.md b/nixos/maintainers/scripts/ec2/README.md
index a1767b96eb6b..250d91618c46 100644
--- a/nixos/maintainers/scripts/ec2/README.md
+++ b/nixos/maintainers/scripts/ec2/README.md
@@ -28,6 +28,25 @@ export AWS_PROFILE=my-profile
 nix run github:NixOS/amis#upload-ami -- --image-info ./result/nix-support/image-info.json
 ```
 
+## image-info.json
+
+`nix-support/image-info.json` describes the built image for uploaders. Besides
+the image `file` and its `format` (`RAW`, `VHD` or `QCOW2`), it records:
+
+* `store`: the `amazonImage.store` setting.
+* `partitions`: the ESP (`esp`), the root file system (`root`) and, with an erofs
+  store, the Nix store (`store`), each with its GPT `label`, partition `number`
+  and `size` in bytes.
+
+Partition numbers depend on the boot mode. Images that can also boot with legacy
+BIOS have Limine's BIOS boot partition first, which moves every other partition
+up by one. With an erofs store, for example, root is partition 3 on UEFI-only
+images and partition 4 otherwise. Find partitions by `label`, or read their
+`number` from this file, instead of hard-coding it.
+
+`partitions.root.size` is the root partition's size in the image. Instances grow
+the partition and its file system to fill the volume on first boot.
+
 ## Roadmap
 
 * @arianvp is planning to perhaps rewrite `upload-ami` to use coldnsap
