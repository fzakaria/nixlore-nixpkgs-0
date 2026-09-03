From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.auth-a2aclr: drop
Date: Thu, 03 Sep 2026 06:43:46 +0000
Message-ID: <559398.patch.3c007f72e0a4@nixpkgs.nixlore.dev>
In-Reply-To: <559398@nixpkgs.nixlore.dev>
References: <559398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559398/commits/3c007f72e0a4a3883e2c14e9c9dcc34f444d7255
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency lacks source and upstream is inactive since 2020: https://gitlab.com/arpa2/nginx-auth-a2aclr
---
 pkgs/servers/http/nginx/module-aliases.nix    |  1 +
 .../nginx/modules/auth-a2aclr/package.nix     | 39 -------------------
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix

diff --git a/pkgs/servers/http/nginx/module-aliases.nix b/pkgs/servers/http/nginx/module-aliases.nix
index 9ddc1e7c1997..e0c2018765b3 100644
--- a/pkgs/servers/http/nginx/module-aliases.nix
+++ b/pkgs/servers/http/nginx/module-aliases.nix
@@ -3,6 +3,7 @@
 self: {
   # keep-sorted start case=no numeric=yes block=yes
 
+  auth-a2aclr = throw "auth-a2aclr was removed because its upstream is unmaintained and its pinned arpa2common dependency no longer builds"; # Added 2026-09-02
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   fluentd = throw "fluentd was removed due to lack of maintenance"; # Added 2026-08-02
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
diff --git a/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix b/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix
deleted file mode 100644
index 69ce5288d03c..000000000000
--- a/pkgs/servers/http/nginx/modules/auth-a2aclr/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  fetchFromGitLab,
-  lib,
-  mkNginxPlugin,
-  arpa2common,
-}:
-
-mkNginxPlugin (finalAttrs: {
-  pname = "auth-a2aclr";
-  version = "0-unstable-2020-08-03";
-
-  src = fetchFromGitLab {
-    owner = "arpa2";
-    repo = "nginx-auth-a2aclr";
-    rev = "bbabf9480bb2b40ac581551883a18dfa6522dd63";
-    hash = "sha256-h2LgMhreCgod+H/bNQzY9BvqG9ezkwikwWB3T6gHH04=";
-  };
-
-  buildInputs = [
-    (arpa2common.overrideAttrs (old: rec {
-      version = "0.7.1";
-
-      src = fetchFromGitLab {
-        owner = "arpa2";
-        repo = "arpa2common";
-        rev = "v${version}";
-        hash = "sha256-8zVsAlGtmya9EK4OkGUMu2FKJRn2Q3bg2QWGjqcii64=";
-      };
-    }))
-  ];
-
-  meta = {
-    broken = true; # overridden arpa2common package fails to build
-    description = "Integrate ARPA2 Resource ACLs into nginx";
-    homepage = "https://gitlab.com/arpa2/nginx-auth-a2aclr";
-    license = lib.licenses.isc;
-    maintainers = [ ];
-  };
-})
