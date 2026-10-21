From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: use uppercase size unit suffix
Date: Wed, 21 Oct 2026 13:25:33 +0000
Message-ID: <576833.patch.d02c4679d7ce@nixpkgs.nixlore.dev>
In-Reply-To: <576833@nixpkgs.nixlore.dev>
References: <576833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576833/commits/d02c4679d7ceac38f7dfb633efb09e25987bac59
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nginx.org/en/docs/syntax.html
> # Sizes and offsets
> Sizes can be specified in bytes, kilobytes, or megabytes using the following suffixes:
> - `k` and `K` for kilobytes
> - `m` and `M` for megabytes
>
> For example, “`1024`”, “`8k`”, “`1m`”.
> Offsets can be also specified in gigabytes using the `g` or `G` suffixes.

Using uppercase can discriminate `m` for mebibytes in size or minute in time.
Some time interval units remains lowercase such as `services.nginx.proxyCachePath.<name>.inactive`:
https://github.com/NixOS/nixpkgs/blob/1120af34f89cc115dd90d40c298bde5d7da1d82d/nixos/modules/services/web-servers/nginx/default.nix#L1204-L1211
https://github.com/NixOS/nixpkgs/blob/1120af34f89cc115dd90d40c298bde5d7da1d82d/nixos/modules/services/web-servers/nginx/default.nix#L122-L128
https://nginx.org/r/proxy_cache_path
> Syntax: proxy_cache_path [...] [inactive=time] [...]
---
 .../modules/services/web-servers/nginx/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e834899ed5b0..48279da44a13 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -252,7 +252,7 @@ let
               ssl_prefer_server_ciphers off;
 
               # Support TLS session resumption (cache and tickets)
-              ssl_session_cache shared:SSL:10m; # ~40k sessions
+              ssl_session_cache shared:SSL:10M; # ~40k sessions
               ssl_session_timeout 1d;
             ''}
 
@@ -260,7 +260,7 @@ let
               brotli on;
               brotli_static on;
               brotli_comp_level 5;
-              brotli_window 512k;
+              brotli_window 512K;
               brotli_min_length 256;
               brotli_types ${lib.concatStringsSep " " compressMimeTypes};
             ''}
@@ -1050,7 +1050,7 @@ in
 
       clientMaxBodySize = mkOption {
         type = types.str;
-        default = "10m";
+        default = "10M";
         description = "Set nginx global client_max_body_size.";
       };
 
@@ -1172,8 +1172,8 @@ in
 
                 keysZoneSize = mkOption {
                   type = types.str;
-                  default = "10m";
-                  example = "32m";
+                  default = "10M";
+                  example = "32M";
                   description = "Set size to shared memory zone.";
                 };
 
@@ -1214,8 +1214,8 @@ in
 
                 maxSize = mkOption {
                   type = types.str;
-                  default = "1g";
-                  example = "2048m";
+                  default = "1G";
+                  example = "2048M";
                   description = "Set maximum cache size";
                 };
               };
