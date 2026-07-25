From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nginxModules: sort aliases and keep sorted
Date: Sat, 25 Jul 2026 19:19:11 +0000
Message-ID: <545717.patch.6088de614ef1@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/6088de614ef178ec3dbf9afa43cd0a92ecc9e364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/aliases.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/aliases.nix b/pkgs/servers/http/nginx/modules/aliases.nix
index ee6343dbccdb..6d2c8b0a279d 100644
--- a/pkgs/servers/http/nginx/modules/aliases.nix
+++ b/pkgs/servers/http/nginx/modules/aliases.nix
@@ -1,13 +1,14 @@
 # Removed or renamed nginx modules
 
 self: {
-  
-  
-  modsecurity-nginx = self.modsecurity;
+  # keep-sorted start case=no numeric=yes block=yes
+
   fastcgi-cache-purge = throw "fastcgi-cache-purge was renamed to cache-purge";
   http_proxy_connect_module_v24 = throw "http_proxy_connect_module_v24 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
   http_proxy_connect_module_v25 = throw "http_proxy_connect_module_v25 was removed because it was not compatible with any supported nginx version"; # Added 2026-07-29
+  modsecurity-nginx = self.modsecurity;
   ngx_aws_auth = throw "ngx_aws_auth was renamed to aws-auth";
   opentracing = throw "opentracing-cpp was removed because opentracing as been archived upstream"; # Added 2025-10-19
   statsd = throw "statsd was removed because its upstream source vanished"; # Added 2026-07-28
+  # keep-sorted end
 }
