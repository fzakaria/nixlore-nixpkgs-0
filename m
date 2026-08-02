From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nginxModules.fluentd: remove
Date: Sun, 02 Aug 2026 10:13:46 +0000
Message-ID: <548381.patch.9525c348d4c1@nixpkgs.nixlore.dev>
In-Reply-To: <548381@nixpkgs.nixlore.dev>
References: <548381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548381/commits/9525c348d4c1ec01784ac3ed0b16f53400877121
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for a while, not updated since 2014 and repo hasn't seen activity
for 7 years.
---
 pkgs/servers/http/nginx/modules/aliases.nix   |  1 +
 .../http/nginx/modules/fluentd/package.nix    | 24 -------------------
 2 files changed, 1 insertion(+), 24 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/fluentd/package.nix

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index 9ca7a2fbc71f..3e49ec7e95a0 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -4,6 +4,7 @@ self: {
   # keep-sorted start case=no numeric=yes block=yes
 
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
+  fluentd = throw "fluentd was removed due to lack of maintenance"; # Added 2026-08-02
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   modsecurity-nginx = self.modsecurity;
diff --git a/pkgs/servers/http/nginx/modules/fluentd/package.nix b/pkgs/servers/http/nginx/modules/fluentd/package.nix
deleted file mode 100644
index 57cd3676de7c..000000000000
--- a/pkgs/servers/http/nginx/modules/fluentd/package.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  mkNginxPlugin,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "fluentd";
-  version = "0.3-unstable-2014-03-28";
-
-  src = fetchFromGitHub {
-    owner = "fluent";
-    repo = "nginx-fluentd-module";
-    rev = "8af234043059c857be27879bc547c141eafd5c13";
-    hash = "sha256-tf+jrac1QGOEwQnmDPmMMvM/Tg1TXTmKysBwndovi/k=";
-  };
-
-  meta = {
-    description = "Fluentd data collector";
-    homepage = "https://github.com/fluent/nginx-fluentd-module";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-})
