From: "Dr Serge" <git@random.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud: direct pre-signed download link
Date: Wed, 11 Mar 2026 11:51:40 +0000
Message-ID: <498820.patch.e536777dd5b1@nixpkgs.nixlore.dev>
In-Reply-To: <498820@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820/commits/e536777dd5b1c799f35816f8226e34eb939fb762
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index cff0f6ff1872..a004d3e8392a 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -214,6 +214,7 @@ let
               'use_ssl' => ${lib.boolToString s3.useSsl},
               ${lib.optionalString (s3.region != null) "'region' => '${s3.region}',"}
               'use_path_style' => ${lib.boolToString s3.usePathStyle},
+              'use_presigned_url' => ${lib.boolToString s3.usePresignedUrl},
               ${lib.optionalString (s3.sseCKeyFile != null) "'sse_c_key' => nix_read_secret('s3_sse_c_key'),"}
             ],
           ]
@@ -765,6 +766,15 @@ in
               `http://hostname.domain/bucket` instead.
             '';
           };
+          usePresignedUrl = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Allow bypassing nextcloud instance and serve files
+              directly from the S3 server. Such a download is protected
+              with a presigned download link.
+            '';
+          };
           sseCKeyFile = lib.mkOption {
             type = lib.types.nullOr lib.types.path;
             default = null;
@@ -1314,6 +1324,14 @@ in
               Use `services.nextcloud.secrets.mail_smtppassword` instead and set it to a file containing the password.
             '';
           }
+          {
+            assertion =
+              lib.versionAtLeast cfg.package.version "33.0.0"
+              || cfg.config.objectstore.s3.use_presigned_url == null;
+            message = ''
+              Presigned URLs are only available on Nextcloud >= 33.0.0.
+            '';
+          }
         ];
       }
 
