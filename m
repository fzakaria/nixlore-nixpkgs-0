From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/gitea: generalize s3/minio option description
Date: Sun, 11 Oct 2026 21:33:42 +0000
Message-ID: <572974.patch.c8b2c551f88e@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974/commits/c8b2c551f88e91a0fbdf564bfa83dffbbb221561
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kept the option name due to gitea still using the minio terminology:

https://docs.gitea.com/administration/config-cheat-sheet/#minio-storage-configuration-storage_minio
---
 nixos/modules/services/misc/gitea.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 3fa09deafe54..8579d151ac8f 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -382,15 +382,15 @@ in
       minioAccessKeyId = mkOption {
         type = types.nullOr types.str;
         default = null;
-        example = "/var/lib/secrets/gitea/minio_access_key_id";
-        description = "Path to a file containing the Minio access key id.";
+        example = "/var/lib/secrets/gitea_s3_access_key";
+        description = "Path to a file containing the S3 Access Key.";
       };
 
       minioSecretAccessKey = mkOption {
         type = types.nullOr types.str;
         default = null;
-        example = "/var/lib/secrets/gitea/minio_secret_access_key";
-        description = "Path to a file containing the Minio secret access key.";
+        example = "/var/lib/secrets/gitea_s3_secret_key";
+        description = "Path to a file containing the S3 Secret Key.";
       };
 
       settings = mkOption {
