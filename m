From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: add acmeS3BucketHost option to virtualHosts
Date: Tue, 30 Jun 2026 10:12:10 +0000
Message-ID: <536986.patch.51f36bd9cb29@nixpkgs.nixlore.dev>
In-Reply-To: <536986@nixpkgs.nixlore.dev>
References: <536986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536986/commits/51f36bd9cb296055f5ddf008a18eae65df76fe22
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that security.acme.certs.<name>.s3Bucket can be used with nginx.
---
 .../services/web-servers/nginx/default.nix    | 36 +++++++++++++++++++
 .../web-servers/nginx/vhost-options.nix       | 13 ++++++-
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e6ae0d95ad3f..ebd8912fa8d3 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -460,6 +460,17 @@ let
             ''
               location ^~ /.well-known/acme-challenge/ {
                 ${optionalString (vhost.acmeFallbackHost != null) "try_files $uri @acme-fallback;"}
+                ${optionalString (vhost.acmeS3BucketHost != null) ''
+                  proxy_redirect off;
+                  proxy_set_header Host ${vhost.acmeS3BucketHost};
+                  proxy_set_header X-Real-IP $remote_addr;
+                  proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
+                  proxy_hide_header x-amz-version-id;
+                  proxy_hide_header x-amz-server-side-encryption;
+                  proxy_hide_header x-amz-id-2;
+                  proxy_hide_header x-amz-request-id;
+                  proxy_pass https://${vhost.acmeS3BucketHost};
+                ''}
                 ${optionalString (vhost.acmeRoot != null) "root ${vhost.acmeRoot};"}
                 auth_basic off;
                 auth_request off;
@@ -1432,6 +1443,31 @@ in
           '';
         }
 
+        {
+          assertion = all (
+            host:
+            !(host.enableACME || host.useACMEHost != null)
+            || (
+              (config.security.acme.certs.${defaultTo host.serverName host.useACMEHost}.s3Bucket != null)
+              -> (host.acmeS3BucketHost != null)
+            )
+          ) (attrValues virtualHosts);
+          message = ''
+            Option services.nginx.service.virtualHosts.<name>.acmeS3BucketHost need to be set
+            accordingly with security.acme.certs.<name>.s3Bucket (usually to "<s3Bucket>.<end-point>").
+          '';
+        }
+
+        {
+          assertion = all (
+            host: (host.acmeS3BucketHost != null -> (host.acmeRoot == null && host.acmeFallbackHost == null))
+          ) (attrValues virtualHosts);
+          message = ''
+            Options services.nginx.service.virtualHosts.<name>.acmeS3BucketHost is mutually exclusive to both
+            services.nginx.virtualHosts.<name>.acmeRoot and services.nginx.virtualHosts.<name>.acmeFallbackHost.
+          '';
+        }
+
         {
           assertion = all (
             host:
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 48691a98d847..bb13233673f0 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -133,9 +133,11 @@ overrideFn {
 
     acmeRoot = mkOption {
       type = types.nullOr types.str;
-      default = "/var/lib/acme/acme-challenge";
+      default = if (config.acmeS3BucketHost != null) then null else "/var/lib/acme/acme-challenge";
+      defaultText = literalExpression ''if (config.acmeS3BucketHost != null) then null else "/var/lib/acme/acme-challenge"'';
       description = ''
         Directory for the ACME challenge, which is **public**. Don't put certs or keys in here.
+        Default to /var/lib/acme/acme-challenge or null if `acmeS3BucketHost` is set.
         Set to null to inherit from config.security.acme.
       '';
     };
@@ -153,6 +155,15 @@ overrideFn {
       '';
     };
 
+    acmeS3BucketHost = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Host of the S3 bucket which to proxy requests.
+        Mandatory if security.acme.certs.<name>.s3Bucket is not null for this virtual host.
+      '';
+    };
+
     addSSL = mkOption {
       type = types.bool;
       default = false;
