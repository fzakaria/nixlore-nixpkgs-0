From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/porxie: update option descriptions
Date: Sat, 16 May 2026 11:28:08 +0000
Message-ID: <520869.patch.40d77b7280a7@nixpkgs.nixlore.dev>
In-Reply-To: <520869@nixpkgs.nixlore.dev>
References: <520869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520869/commits/40d77b7280a741750ab99aae7194a5bc3adcbb83
X-GitHub-Login: Blooym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/porxie.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/porxie.nix b/nixos/modules/services/networking/porxie.nix
index cb02f1cb067f..5b29831ff87a 100644
--- a/nixos/modules/services/networking/porxie.nix
+++ b/nixos/modules/services/networking/porxie.nix
@@ -76,22 +76,23 @@ in
             default = null;
             apply = v: if v != null then lib.concatStringsSep "," v else null;
             description = ''
-              Blob MIME types that can be served.
+              Blob mimetypes that can be served. Wildcards are supported "*/*", "image/*", etc.
 
-              Validation is done loosely via content inference. Further validation can be done by
-              a layer above this proxy, such as an image transformation service. When inference
-              fails, the blob's type falls back to `application/octet-stream`. When that type is
-              allowed, blobs failing inference can still be served.
+              Validation is done loosely via content sniffing. Further validation can be done by a layer
+              above this proxy, such as an image transformation service. When inference fails, the blob's
+              type falls back to `application/octet-stream`. When that type is allowed, blobs failing
+              inference can still be served.
             '';
           };
           PORXIE_BLOB_MAX_SIZE = lib.mkOption {
             type = lib.types.nullOr lib.types.str;
             default = null;
             description = ''
-              Maximum blob size that can be fetched and served.
+              Maximum blob size that can be served.
 
-              Blobs that exceed this limit will return HTTP 413. The minimum value is 512kb
-              and the maximum is the system's total memory.
+              Blobs that exceed this limit will return HTTP 413.
+
+              The minimum value is 512kb and the maximum is the system's total memory.
             '';
           };
           PORXIE_BLOB_CACHE_HEADER = lib.mkOption {
