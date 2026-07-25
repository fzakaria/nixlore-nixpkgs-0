From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nginxModules.http_proxy_connect_module_v25: drop
Date: Sat, 25 Jul 2026 19:19:10 +0000
Message-ID: <545717.patch.5b57f448c50f@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/5b57f448c50fe88513eb8e429ce4dd9864a65813
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No compatible nginx version remains.
---
 pkgs/servers/http/nginx/modules/aliases.nix   |  2 ++
 .../http_proxy_connect_module_v25/package.nix | 30 -------------------
 2 files changed, 2 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/http_proxy_connect_module_v25/package.nix

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index 1120d531430b..ee6343dbccdb 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -2,9 +2,11 @@
 
 self: {
   
+  
   modsecurity-nginx = self.modsecurity;
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
+  http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
   statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
diff --git a/pkgs/servers/http/nginx/modules/http_proxy_connect_module_v25/package.nix b/pkgs/servers/http/nginx/modules/http_proxy_connect_module_v25/package.nix
deleted file mode 100644
index 6a36fe9282c6..000000000000
--- a/pkgs/servers/http/nginx/modules/http_proxy_connect_module_v25/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  mkNginxPlugin,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "http_proxy_connect";
-  version = "0.0.5-unstable-2023-06-19";
-
-  src = fetchFromGitHub {
-    owner = "chobits";
-    repo = "ngx_http_proxy_connect_module";
-    rev = "dcb9a2c614d376b820d774db510d4da12dfe1e5b";
-    hash = "sha256-AzMhTSzmk3osSYy2q28/hko1v2AOTnY/dP5IprqGlQo=";
-  };
-
-  nginxPatches = [
-    "${finalAttrs.src}/patch/proxy_connect_rewrite_102101.patch"
-  ];
-
-  passthru.supports = with lib.versions; version: major version == "1" && minor version == "25";
-
-  meta = {
-    description = "Forward proxy module for CONNECT request handling";
-    homepage = "https://github.com/chobits/ngx_http_proxy_connect_module";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-})
