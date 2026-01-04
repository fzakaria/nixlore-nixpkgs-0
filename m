From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixosTests.ec2-nixops: fix image.imageFile -> image.fileName
Date: Sun, 04 Jan 2026 16:47:47 +0000
Message-ID: <476897.patch.4e9154173d7f@nixpkgs.nixlore.dev>
In-Reply-To: <476897@nixpkgs.nixlore.dev>
References: <476897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476897/commits/4e9154173d7fccb7110ef642cc0a6a379643d6d3
X-GitHub-Login: jrddunbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The image.imageFile option was renamed to image.fileName. This broke
the ec2-nixops test at evaluation time.
---
 nixos/tests/ec2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ec2.nix b/nixos/tests/ec2.nix
index 7a336445d793..ae9a79db5403 100644
--- a/nixos/tests/ec2.nix
+++ b/nixos/tests/ec2.nix
@@ -59,7 +59,7 @@ let
         }
       ];
     }).config;
-  image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.imageFile}";
+  image = "${imageCfg.system.build.amazonImage}/${imageCfg.image.fileName}";
 
   sshKeys = import ./ssh-keys.nix pkgs;
   snakeOilPrivateKey = sshKeys.snakeOilPrivateKey.text;
