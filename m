From: "Jonah Bron" <hi@jonah.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: Turn Nginx pid directive into a NixOS config option
Date: Sat, 13 Dec 2025 20:27:27 +0000
Message-ID: <470541.patch.a6a395100d37@nixpkgs.nixlore.dev>
In-Reply-To: <470541@nixpkgs.nixlore.dev>
References: <470541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470541/commits/a6a395100d37a9fb412a658c1c07e758c7a4e00d
X-GitHub-Login: jonahbron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixed option is not always the desired option, nor is it always desirable
to set pid at all.
---
 .../modules/services/web-servers/nginx/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e557ee92f7a7..1ab0ecd6e225 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -163,7 +163,9 @@ let
       ''
         ${cfg.prependConfig}
 
-        pid /run/nginx/nginx.pid;
+        ${optionalString (cfg.pid != "") ''
+          pid ${cfg.pid};
+        ''}
         error_log ${cfg.logError};
         daemon off;
 
@@ -805,6 +807,14 @@ in
         '';
       };
 
+      pid = mkOption {
+        default = "/run/nginx/nginx.pid";
+        type = types.str;
+        description = ''
+          Defines a file that will store the process ID of the main process.
+        '';
+      };
+
       preStart = mkOption {
         type = types.lines;
         default = "";
@@ -1679,7 +1689,7 @@ in
       rotate = 26;
       compress = true;
       delaycompress = true;
-      postrotate = "[ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`";
+      postrotate = "[ ! -f ${cfg.pid} ] || kill -USR1 `cat ${cfg.pid}`";
     };
   };
 }
