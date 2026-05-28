From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nginx: add daemon option to geenrate config with 'deamon on;'
Date: Thu, 28 May 2026 13:42:45 +0000
Message-ID: <525211.patch.7564611d6234@nixpkgs.nixlore.dev>
In-Reply-To: <525211@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211/commits/7564611d6234dc97b246bd025c2756be6b349928
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows for custom deployment of nginx, with, eg., support for
non-stop upgrade (cf. https://www.digitalocean.com/community/tutorials/how-to-upgrade-nginx-in-place-without-dropping-client-connections).
---
 nixos/modules/services/web-servers/nginx/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 7f0b86e5127b..dee1f0f71244 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -166,7 +166,7 @@ let
 
         pid ${cfg.pidFile};
         error_log ${cfg.logError};
-        daemon off;
+        daemon ${if cfg.daemon then "on" else "off"};
 
         ${optionalString cfg.enableQuicBPF ''
           quic_bpf on;
@@ -828,6 +828,15 @@ in
         '';
       };
 
+      daemon = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Whether NGINX runs in the background (daemon mode) or in the foreground (default).
+          Note that running nginx in daemon mode requires manual adjustments to the systemd service.
+        '';
+      };
+
       preStart = mkOption {
         type = types.lines;
         default = "";
@@ -847,6 +856,7 @@ in
           - [](#opt-services.nginx.httpConfig)
           - [](#opt-services.nginx.pidFile)
           - [](#opt-services.nginx.logError)
+          - [](#opt-services.nginx.daemon)
 
           If additional verbatim config in addition to other options is needed,
           [](#opt-services.nginx.appendConfig) should be used instead.
