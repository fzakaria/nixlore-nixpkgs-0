From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nginxModules.naxsi: remove
Date: Sun, 02 Aug 2026 10:13:47 +0000
Message-ID: <548381.patch.84261cd0c2ff@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/84261cd0c2ff34daaecdb3b497118e4b16bc23a9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build broken & repo archived.
---
 pkgs/servers/http/nginx/modules/aliases.nix   |  1 +
 .../http/nginx/modules/naxsi/package.nix      | 26 -------------------
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/naxsi/package.nix

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index 3e49ec7e95a0..9ddc1e7c1997 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -8,6 +8,7 @@ self: {
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   modsecurity-nginx = self.modsecurity;
+  naxsi = throw "naxsi was removed because the build was broken & the repo is archived"; # Added 2026-08-02
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
   pagespeed = throw "pagespeed was removed because the upstream repo is archived & the build was broken"; # Added 2026-08-02
diff --git a/pkgs/servers/http/nginx/modules/naxsi/package.nix b/pkgs/servers/http/nginx/modules/naxsi/package.nix
deleted file mode 100644
index c1af28a7d076..000000000000
--- a/pkgs/servers/http/nginx/modules/naxsi/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  mkNginxPlugin,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "naxsi";
-  version = "1.0-unstable-2020-09-10";
-
-  src = fetchFromGitHub {
-    owner = "nbs-system";
-    repo = "naxsi";
-    rev = "95ac520eed2ea04098a76305fd0ad7e9158840b7";
-    sha256 = "0b5pnqkgg18kbw5rf2ifiq7lsx5rqmpqsql6hx5ycxjzxj6acfb3";
-  };
-
-  sourceRoot = "${finalAttrs.src.name}/naxsi_src";
-
-  meta = {
-    description = "Open-source, high performance, low rules maintenance WAF";
-    homepage = "https://github.com/nbs-system/naxsi";
-    license = lib.licenses.gpl3;
-    maintainers = [ ];
-  };
-})
