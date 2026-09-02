From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/selfoss: add support for configuring nginx
Date: Wed, 02 Sep 2026 18:50:10 +0000
Message-ID: <559239.patch.06a65c4607be@nixpkgs.nixlore.dev>
In-Reply-To: <559239@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239/commits/06a65c4607be074f3f8dd6b7e90c17d32e9ef7ad
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds module support for a basic nginx setup. Some of the
configuration has been adapted from the upstream nginx config:

https://github.com/fossar/selfoss/blob/3088ddc2164ab87cc45fa54bdb5520897359ca99/.nginx.conf
---
 nixos/modules/services/web-apps/selfoss.nix | 50 +++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 6fd7f769e42f..30b40e4e21a3 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -167,6 +167,27 @@ in
           for supported values.
         '';
       };
+
+      nginx = {
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            Whether to configure a Nginx virtual host to serve selfoss.
+
+            Further nginx configuration can be done by adapting `services.nginx.virtualHosts.''${config.services.selfoss.nginx.virtualHost}`.
+            See [](#opt-services.nginx.virtualHosts) for further information.
+          '';
+        };
+        virtualHost = mkOption {
+          type = types.str;
+          default = "selfoss";
+          description = ''
+            Name of the nginx virtualhost to use and set up. Only relevant when
+            {option}`services.selfoss.nginx.enable` is `true`.
+          '';
+        };
+      };
     };
   };
 
@@ -225,5 +246,34 @@ in
 
     };
 
+    services.nginx = mkIf cfg.nginx.enable {
+      enable = true;
+      virtualHosts.${cfg.nginx.virtualHost} = {
+        root = dataDir;
+        locations = {
+          "~* \\ (gif|jpg|png)".extraConfig = ''
+            expires 30d;
+          '';
+          "~ ^/(favicons|thumbnails)/.*$".tryFiles = "$uri /data/$uri";
+          "~* ^/(data/logs|data/sqlite|config\\.ini)".extraConfig = ''
+            deny all;
+          '';
+          "/" = {
+            index = "index.php";
+            tryFiles = "$uri /public/$uri /index.php$is_args$args";
+          };
+          "~ \\.php$".extraConfig = ''
+            fastcgi_pass unix:${config.services.phpfpm.pools.${cfg.pool}.socket};
+            fastcgi_index index.php;
+            include ${config.services.nginx.package}/conf/fastcgi.conf;
+          '';
+        };
+      };
+    };
+
+    systemd.services."phpfpm-${cfg.pool}" = {
+      after = [ "selfoss-config.service" ];
+      requires = [ "selfoss-config.service" ];
+    };
   };
 }
