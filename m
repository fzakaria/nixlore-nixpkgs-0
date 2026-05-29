From: "Lyna" <git@blooym.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/porxie: update options for version
Date: Fri, 29 May 2026 12:34:55 +0000
Message-ID: <525552.patch.6f4d83557402@nixpkgs.nixlore.dev>
In-Reply-To: <525552@nixpkgs.nixlore.dev>
References: <525552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525552/commits/6f4d835574021102b3e4244dcfb53983c6d91eef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e244279d81644dc1fcd06772e75b2850cbcc6a79)
---
 nixos/modules/services/networking/porxie.nix | 74 ++++----------------
 1 file changed, 15 insertions(+), 59 deletions(-)

diff --git a/nixos/modules/services/networking/porxie.nix b/nixos/modules/services/networking/porxie.nix
index 5b29831ff87a..5ed075eb71a7 100644
--- a/nixos/modules/services/networking/porxie.nix
+++ b/nixos/modules/services/networking/porxie.nix
@@ -62,10 +62,10 @@ in
             description = ''
               Admin password for authenticating privileged requests.
 
-              When unset, all authenticated endpoints will reject requests with HTTP 401.
-
               Authenticated requests always expect the username `admin` as per specification.
 
+              When not set, authenticated endpoints will be unavailable.
+
               Should be set via {option}`environmentFiles` rather than directly.
             '';
           };
@@ -90,20 +90,17 @@ in
             description = ''
               Maximum blob size that can be served.
 
-              Blobs that exceed this limit will return HTTP 413.
-
-              The minimum value is 512kb and the maximum is the system's total memory.
+              This value cannot be set higher than the system's total memory.
             '';
           };
           PORXIE_BLOB_CACHE_HEADER = lib.mkOption {
             type = lib.types.nullOr lib.types.str;
             default = null;
             description = ''
-              The `Cache-Control` header value to send alongside blob responses.
+              The Cache-Control header value to send alongside blob responses.
 
-              This does not affect internal cache lifetimes, only how downstream clients such as
-              CDNs and browsers are instructed to cache responses. Intermediary caches may need
-              to be cleared manually for changes to take effect quickly.
+              This does not affect internal cache lifetimes, only how downstream clients such as CDNs
+              and browsers are instructed to cache responses.
             '';
           };
           PORXIE_BLOB_PROCESSING_TIMEOUT = lib.mkOption {
@@ -116,39 +113,12 @@ in
             default = null;
             description = "Maximum duration before blob fetch requests are timed out.";
           };
-          PORXIE_BLOB_HTTP_CONNECT_TIMEOUT = lib.mkOption {
-            type = lib.types.nullOr lib.types.str;
-            default = null;
-            description = ''
-              Maximum duration before an attempted connection to a blob upstream is aborted.
-
-              This value should be lower than {option}`settings.PORXIE_BLOB_HTTP_TIMEOUT`.
-            '';
-          };
 
           # Identity.
           PORXIE_IDENTITY_PLC_URL = lib.mkOption {
             type = lib.types.nullOr lib.types.str;
             default = null;
-            description = ''
-              URL of the PLC instance used for `did:plc` lookups.
-
-              Can typically be left as default unless using a custom or local development setup.
-            '';
-          };
-          PORXIE_IDENTITY_HTTP_TIMEOUT = lib.mkOption {
-            type = lib.types.nullOr lib.types.str;
-            default = null;
-            description = "Maximum duration before identity resolution requests are timed out.";
-          };
-          PORXIE_IDENTITY_HTTP_CONNECT_TIMEOUT = lib.mkOption {
-            type = lib.types.nullOr lib.types.str;
-            default = null;
-            description = ''
-              Maximum duration before a connection attempt to an identity upstream is aborted.
-
-              This value should be lower than {option}`settings.PORXIE_IDENTITY_HTTP_TIMEOUT`.
-            '';
+            description = "URL of the PLC instance used for `did:plc` lookups.";
           };
 
           # Cache.
@@ -158,8 +128,7 @@ in
             description = ''
               Total memory allocation for the internal cache.
 
-              Blobs are cached using an LFU policy. The most frequently requested blobs are kept
-              longest when the cache approaches its limit.
+              Blobs are cached using an LFU policy. The most frequently requested blobs are kept longest when the cache reaches maximum size.
 
               For production deployments, a CDN or caching layer in front of this server is
               recommended for lower latency and better global availability.
@@ -195,7 +164,7 @@ in
             description = ''
               Policy service URL that DID+CID pairs will be checked against.
 
-              Requests are sent via XRPC to `<url>/xrpc/dev.blooym.porxie.getBlobPolicy?did=<did>&cid=<cid>`.
+              Requests are sent via XRPC to `<url>/xrpc/dev.blooym.porxie.getBlobPolicy`.
             '';
           };
           PORXIE_POLICY_REQUEST_HEADERS = lib.mkOption {
@@ -203,10 +172,11 @@ in
             default = null;
             apply = v: if v != null then lib.concatStringsSep "|" v else null;
             description = ''
-              Headers sent alongside all requests to the policy service.
+              Headers sent alongside requests to the policy service.
+
               Each header must be in the format `Name: value`.
 
-              As pipes are used as a delimiter, they cannot be contained in header values.
+              As pipes are used as a delimiter, they cannot be contained in headers.
 
               Should be set via {option}`environmentFiles` for sensitive values such as API keys.
             '';
@@ -216,24 +186,10 @@ in
             default = null;
             apply = v: if v != null then lib.boolToString v else null;
             description = ''
-              Allow requests to proceed if the policy service is unavailable.
-
-              Warning: enabling this means restricted blobs may be served when the policy
-              service is unreachable.
-            '';
-          };
-          PORXIE_POLICY_HTTP_TIMEOUT = lib.mkOption {
-            type = lib.types.nullOr lib.types.str;
-            default = null;
-            description = "Maximum duration before policy service requests are timed out.";
-          };
-          PORXIE_POLICY_HTTP_CONNECT_TIMEOUT = lib.mkOption {
-            type = lib.types.nullOr lib.types.str;
-            default = null;
-            description = ''
-              Maximum duration before an attempted connection to the policy service is aborted.
+              Allow requests to proceed even if the policy service is unavailable.
 
-              This value should be lower than {option}`settings.PORXIE_POLICY_HTTP_TIMEOUT`.
+              Warning: enabling this means restricted blobs may be served when the policy service
+              is unavailable.
             '';
           };
         };
