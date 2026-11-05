From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: disable channel copying if channels are disabled
Date: Thu, 05 Nov 2026 23:18:45 +0000
Message-ID: <583817.patch.cd5ab2bdce85@nixpkgs.nixlore.dev>
In-Reply-To: <583817@nixpkgs.nixlore.dev>
References: <583817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583817/commits/cd5ab2bdce85b892baaef58da73598557d68a192
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e117b1d28d52..3c0bfde5362f 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -105,7 +105,7 @@ in
         inherit (cfg) contents format;
         name = config.image.baseName;
 
-        includeChannel = true;
+        includeChannel = config.nix.channel.enable;
 
         bootSize = 1000; # 1G is the minimum EBS volume
 
@@ -161,6 +161,8 @@ in
         inherit (config.image) baseName;
         name = config.image.baseName;
 
+        copyChannel = config.nix.channel.enable;
+
         fsType = "ext4";
         partitionTableType = if config.ec2.efi then "efi" else "legacy+gpt";
 
