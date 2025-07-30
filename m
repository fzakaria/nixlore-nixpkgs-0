From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/outline: add support for S3 Transfer Acceleration
Date: Wed, 30 Jul 2025 01:26:08 +0000
Message-ID: <429498.patch.069ad13822ac@nixpkgs.nixlore.dev>
In-Reply-To: <429498@nixpkgs.nixlore.dev>
References: <429498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429498/commits/069ad13822ac1a8454446673b3c7634cb2e39fea
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An optional extension for anyone using the transfer acceleration, either
on S3 or as a workaround for non-public S3 services.
---
 nixos/modules/services/web-apps/outline.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index 642f806b9763..ac7e69dddf95 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -166,6 +166,13 @@ in
             type = lib.types.str;
             description = "S3 access key.";
           };
+          accelerateUrl = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            description = ''
+              URL for AWS S3 [transfer acceleration](https://docs.aws.amazon.com/AmazonS3/latest/userguide/transfer-acceleration.html).
+            '';
+          };
           secretKeyFile = lib.mkOption {
             type = lib.types.path;
             description = "File path that contains the S3 secret key.";
@@ -682,6 +689,10 @@ in
             AWS_S3_ACL = cfg.storage.acl;
           })
 
+          (lib.mkIf (cfg.storage.storageType == "s3" && cfg.storage.accelerateUrl != null) {
+            AWS_S3_ACCELERATE_URL = cfg.storage.accelerateUrl;
+          })
+
           (lib.mkIf (cfg.slackAuthentication != null) {
             SLACK_CLIENT_ID = cfg.slackAuthentication.clientId;
           })
