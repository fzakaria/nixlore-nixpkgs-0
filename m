From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nginxModules.statsd: drop
Date: Sat, 25 Jul 2026 19:19:03 +0000
Message-ID: <545717.patch.053f157bd9a4@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/053f157bd9a435fa4b20df60244f2a6c0f357bd7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository is down and the source can't be retrieved any longer.

Last update in nixpkgs was in 2018, over 8 years ago.
---
 pkgs/servers/http/nginx/modules/aliases.nix   |  1 +
 .../http/nginx/modules/statsd/package.nix     | 24 -------------------
 2 files changed, 1 insertion(+), 24 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/statsd/package.nix

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index 45c31fd5d9e7..f1a2c352364a 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -5,4 +5,5 @@ self: {
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
+  statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
 }
diff --git a/pkgs/servers/http/nginx/modules/statsd/package.nix b/pkgs/servers/http/nginx/modules/statsd/package.nix
deleted file mode 100644
index 585f92b8d606..000000000000
--- a/pkgs/servers/http/nginx/modules/statsd/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  mkNginxPlugin,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "statsd";
-  version = "0"; # repo down
-
-  src = fetchFromGitHub {
-    owner = "harvesthq";
-    repo = "nginx-statsd";
-    rev = "b970e40467a624ba710c9a5106879a0554413d15";
-    sha256 = "1x8j4i1i2ahrr7qvz03vkldgdjdxi6mx75mzkfizfcc8smr4salr";
-  };
-
-  meta = {
-    description = "Send statistics to statsd";
-    homepage = "https://github.com/harvesthq/nginx-statsd";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-})
