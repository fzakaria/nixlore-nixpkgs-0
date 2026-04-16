From: "Niko Klanecek" <niko@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amazon-image: default to raw format instead of vpc
Date: Thu, 16 Apr 2026 15:42:58 +0000
Message-ID: <510638.patch.65b3cff5546a@nixpkgs.nixlore.dev>
In-Reply-To: <510638@nixpkgs.nixlore.dev>
References: <510638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510638/commits/65b3cff5546a616aa1a70267e3792fa3feb6ebf4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the move to EBS Direct API uploads (PutSnapshotBlock), raw images
can be uploaded directly without conversion, making the qemu-img vpc
conversion step unnecessary.

This avoids a build-time format conversion and simplifies upload
workflows that use the EBS Direct API (e.g. NixOS/amis#364).

(cherry picked from commit 23d4ad8970ab34f07939ed9313aa0091914c7d8a)
---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index e0bb2b6d50ef..0f19d972a5db 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -76,7 +76,7 @@ in
         "qcow2"
         "vpc"
       ];
-      default = "vpc";
+      default = "raw";
       description = "The image format to output";
     };
   };
