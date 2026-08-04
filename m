From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules: move aliases file out of modules directory
Date: Tue, 04 Aug 2026 20:41:48 +0000
Message-ID: <549286.patch.334813be5aee@nixpkgs.nixlore.dev>
In-Reply-To: <549286@nixpkgs.nixlore.dev>
References: <549286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549286/commits/334813be5aee78e4c05d57b0db98d81eef27086a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the autocalling function creates an aliases attribute set
within the nginxModules package set.
---
 pkgs/servers/http/nginx/module-aliases.nix  | 17 +++++++++++++++++
 pkgs/servers/http/nginx/modules/aliases.nix | 17 -----------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 18 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/servers/http/nginx/module-aliases.nix
 delete mode 100644 pkgs/servers/http/nginx/modules/aliases.nix

diff --git a/pkgs/servers/http/nginx/module-aliases.nix b/pkgs/servers/http/nginx/module-aliases.nix
new file mode 100644
index 000000000000..9ddc1e7c1997
--- /dev/null
+++ b/pkgs/servers/http/nginx/module-aliases.nix
@@ -0,0 +1,17 @@
+# Removed or renamed nginx modules
+
+self: {
+  # keep-sorted start case=no numeric=yes block=yes
+
+  fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
+  fluentd = throw "fluentd was removed due to lack of maintenance"; # Added 2026-08-02
+  http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
+  http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
+  modsecurity-nginx = self.modsecurity;
+  naxsi = throw "naxsi was removed because the build was broken & the repo is archived"; # Added 2026-08-02
+  ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
+  opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
+  pagespeed = throw "pagespeed was removed because the upstream repo is archived & the build was broken"; # Added 2026-08-02
+  statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
+  # keep-sorted end
+}
diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
deleted file mode 100644
index 9ddc1e7c1997..000000000000
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-# Removed or renamed nginx modules
-
-self: {
-  # keep-sorted start case=no numeric=yes block=yes
-
-  fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
-  fluentd = throw "fluentd was removed due to lack of maintenance"; # Added 2026-08-02
-  http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
-  http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
-  modsecurity-nginx = self.modsecurity;
-  naxsi = throw "naxsi was removed because the build was broken & the repo is archived"; # Added 2026-08-02
-  ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
-  opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
-  pagespeed = throw "pagespeed was removed because the upstream repo is archived & the build was broken"; # Added 2026-08-02
-  statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
-  # keep-sorted end
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff5c2b2eed29..b1fe6864b88c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7476,7 +7476,7 @@ with pkgs;
           directory = ../servers/http/nginx/modules;
         };
 
-        aliases = import ../servers/http/nginx/modules/aliases.nix self;
+        aliases = import ../servers/http/nginx/module-aliases.nix self;
       in
       packages // (lib.optionalAttrs config.allowAliases aliases)
     )
