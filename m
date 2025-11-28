From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nextcloud: follow variable rename
Date: Fri, 28 Nov 2025 20:54:57 +0000
Message-ID: <466054.patch.fb9b54f50757@nixpkgs.nixlore.dev>
In-Reply-To: <466054@nixpkgs.nixlore.dev>
References: <466054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466054/commits/fb9b54f50757012f261f010a7df3cc9d21ce97b9
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evaluation warning: The option
`services.nextcloud.config.objectstore.s3.autocreate' defined in
`<unknown-file>' has been renamed to
`services.nextcloud.config.objectstore.s3.verify_bucket_exists'.
---
 nixos/tests/nextcloud/with-objectstore.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nextcloud/with-objectstore.nix b/nixos/tests/nextcloud/with-objectstore.nix
index 44777d6d8ac0..0b2b946f3de6 100644
--- a/nixos/tests/nextcloud/with-objectstore.nix
+++ b/nixos/tests/nextcloud/with-objectstore.nix
@@ -38,7 +38,7 @@ runTest (
           services.nextcloud.config.objectstore.s3 = {
             enable = true;
             bucket = "nextcloud";
-            autocreate = true;
+            verify_bucket_exists = true;
             key = accessKey;
             secretFile = "${pkgs.writeText "secretKey" secretKey}";
             hostname = "acme.test";
