From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nginxModules.pagespeed: remove
Date: Sun, 02 Aug 2026 10:13:45 +0000
Message-ID: <548381.patch.0b7688d3e00c@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/0b7688d3e00c60914ff06062133e25d0f332702e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo was archived last year & build is broken.
---
 pkgs/servers/http/nginx/modules/aliases.nix   |  1 +
 .../http/nginx/modules/pagespeed/package.nix  | 51 -------------------
 2 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/pagespeed/package.nix

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index 6d2c8b0a279d..9ca7a2fbc71f 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -9,6 +9,7 @@ self: {
   modsecurity-nginx = self.modsecurity;
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
+  pagespeed = throw "pagespeed was removed because the upstream repo is archived & the build was broken"; # Added 2026-08-02
   statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
   # keep-sorted end
 }
diff --git a/pkgs/servers/http/nginx/modules/pagespeed/package.nix b/pkgs/servers/http/nginx/modules/pagespeed/package.nix
deleted file mode 100644
index 696bdfdde986..000000000000
--- a/pkgs/servers/http/nginx/modules/pagespeed/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  libuuid,
-  mkNginxPlugin,
-  psol,
-  runCommand,
-  zlib,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "pagespeed";
-  version = psol.version;
-
-  src =
-    let
-      moduleSrc = fetchFromGitHub {
-        owner = "apache";
-        repo = "incubator-pagespeed-ngx";
-        rev = "v${psol.version}-stable";
-        sha256 = "0ry7vmkb2bx0sspl1kgjlrzzz6lbz07313ks2lr80rrdm2zb16wp";
-      };
-    in
-    runCommand "ngx_pagespeed"
-      {
-        meta = {
-          description = "PageSpeed module for Nginx";
-          homepage = "https://developers.google.com/speed/pagespeed/module/";
-          license = lib.licenses.asl20;
-        };
-      }
-      ''
-        cp -r "${moduleSrc}" "$out"
-        chmod -R +w "$out"
-        ln -s "${psol}" "$out/psol"
-      '';
-
-  buildInputs = [
-    zlib
-    libuuid
-  ]; # psol deps
-
-  allowMemoryWriteExecute = true;
-
-  meta = {
-    description = "Automatic PageSpeed optimization";
-    homepage = "https://github.com/apache/incubator-pagespeed-ngx";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-})
