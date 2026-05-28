From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/nginx: add option for pid file
Date: Thu, 28 May 2026 13:42:43 +0000
Message-ID: <525211.patch.32dae649f0cd@nixpkgs.nixlore.dev>
In-Reply-To: <525211@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211/commits/32dae649f0cd30e4a64dba326657c8968574f3a3
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avoid hardcoding of the path in eg. logrotate or custom scripts.
---
 nixos/modules/services/web-servers/nginx/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 73efd441d23d..b2467a7d2930 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -163,7 +163,7 @@ let
       ''
         ${cfg.prependConfig}
 
-        pid /run/nginx/nginx.pid;
+        pid ${cfg.pidFile};
         error_log ${cfg.logError};
         daemon off;
 
@@ -791,6 +791,12 @@ in
         '';
       };
 
+      pidFile = mkOption {
+        type = types.str;
+        default = "/run/nginx/nginx.pid";
+        description = "Location of Nginx pid file";
+      };
+
       logError = mkOption {
         default = "stderr";
         type = types.str;
@@ -825,6 +831,7 @@ in
           {file}`nginx.conf` except for
           - [](#opt-services.nginx.appendConfig)
           - [](#opt-services.nginx.httpConfig)
+          - [](#opt-services.nginx.pidFile)
           - [](#opt-services.nginx.logError)
 
           If additional verbatim config in addition to other options is needed,
@@ -1696,7 +1703,7 @@ in
       rotate = 26;
       compress = true;
       delaycompress = true;
-      postrotate = "[ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`";
+      postrotate = "[ ! -f ${cfg.pidFile} ] || kill -USR1 `cat ${cfg.pidFile}`";
     };
   };
 }
