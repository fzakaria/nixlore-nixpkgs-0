From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxModules.opentracing: drop
Date: Sun, 19 Oct 2025 01:06:31 +0000
Message-ID: <453386.patch.37f7e5635072@nixpkgs.nixlore.dev>
In-Reply-To: <453386@nixpkgs.nixlore.dev>
References: <453386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453386/commits/37f7e563507226c6875152de5eb06d96bab00b71
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 26 +-------------------------
 1 file changed, 1 insertion(+), 25 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 45e7740ad8de..ded98d770493 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -28,7 +28,6 @@
   luajit_openresty,
   msgpuck,
   openssl,
-  opentracing-cpp,
   pam,
   psol,
   which,
@@ -559,30 +558,6 @@ let
       };
     };
 
-    opentracing = {
-      name = "opentracing";
-      src =
-        let
-          src' = fetchFromGitHub {
-            name = "opentracing";
-            owner = "opentracing-contrib";
-            repo = "nginx-opentracing";
-            rev = "v0.10.0";
-            sha256 = "1q234s3p55xv820207dnh4fcxkqikjcq5rs02ai31ylpmfsf0kkb";
-          };
-        in
-        "${src'}/opentracing";
-
-      inputs = [ opentracing-cpp ];
-
-      meta = with lib; {
-        description = "Enable requests served by nginx for distributed tracing via The OpenTracing Project";
-        homepage = "https://github.com/opentracing-contrib/nginx-opentracing";
-        license = with licenses; [ asl20 ];
-        maintainers = [ ];
-      };
-    };
-
     pagespeed = {
       name = "pagespeed";
       src =
@@ -1115,4 +1090,5 @@ self
   modsecurity-nginx = self.modsecurity;
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
+  opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
 }
