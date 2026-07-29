From: "Daniel Thwaites" <danth@danth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: improve `Cache-Control` headers
Date: Wed, 29 Jul 2026 22:49:14 +0000
Message-ID: <547237.patch.3d06977a015d@nixpkgs.nixlore.dev>
In-Reply-To: <547237@nixpkgs.nixlore.dev>
References: <547237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547237/commits/3d06977a015d0ff00fb80af1eafaac88f51f358d
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index ab087cbce682..b735aaa78771 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1640,6 +1640,20 @@ in
 
         services.nginx.enable = lib.mkDefault true;
 
+        services.nginx.appendHttpConfig = ''
+          map $arg_v $nextcloud_v_immutable {
+            "" "";
+            default ", immutable";
+          }
+          map $uri $nextcloud_chunk_immutable {
+            "~\.chunk\.(?:css|js|mjs)$" ", immutable";
+            default "";
+          }
+        '';
+
+        # The checker does not understand add_header_inherit.
+        services.nginx.validateConfigFile = false;
+
         services.nginx.virtualHosts.${cfg.hostName} = {
           root = webroot;
           locations = {
@@ -1709,8 +1723,11 @@ in
             "~ \\.(?:css|js|mjs|svg|gif|ico|jpg|jpeg|png|webp|wasm|tflite|map|html|ttf|bcmap|mp4|webm|ogg|flac)$".extraConfig =
               ''
                 try_files $uri /index.php$request_uri;
-                expires 6M;
                 access_log off;
+
+                add_header Cache-Control "public, max-age=31536000$nextcloud_v_immutable$nextcloud_chunk_immutable";
+                add_header_inherit merge;
+
                 location ~ \.mjs$ {
                   default_type text/javascript;
                 }
