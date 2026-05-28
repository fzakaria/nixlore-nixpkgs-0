From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/nginx: add option for config files included in http block
Date: Thu, 28 May 2026 13:42:44 +0000
Message-ID: <525211.patch.e41f4dbbaecb@nixpkgs.nixlore.dev>
In-Reply-To: <525211@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211/commits/e41f4dbbaecb9f210f92f0a65810d4b5b2e6f45a
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for various reason (eg. security), one might want to change/empty
the list of config files included in the http block.
---
 .../services/web-servers/nginx/default.nix     | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b2467a7d2930..7f0b86e5127b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -152,8 +152,9 @@ let
     include ${cfg.defaultMimeTypes};
     types_hash_max_size ${toString cfg.typesHashMaxSize};
 
-    include ${cfg.package}/conf/fastcgi.conf;
-    include ${cfg.package}/conf/uwsgi_params;
+    ${concatMapStringsSep "\n" (i: ''
+      include ${i};
+    '') cfg.commonHttpIncludes}
 
     default_type application/octet-stream;
   '';
@@ -764,6 +765,19 @@ in
         '';
       };
 
+      commonHttpIncludes = mkOption {
+        type = types.listOf types.path;
+        default = [
+          "${cfg.package}/conf/fastcgi.conf"
+          "${cfg.package}/conf/uwsgi_params"
+        ];
+        defaultText = literalExpression ''[ "''${cfg.package}/conf/fastcgi.conf" "''${cfg.package}/conf/uwsgi_params" ]'';
+        example = literalExpression "[ ]";
+        description = ''
+          List of configuration files to include in the http block.
+        '';
+      };
+
       package = mkOption {
         default = pkgs.nginxStable;
         defaultText = literalExpression "pkgs.nginxStable";
