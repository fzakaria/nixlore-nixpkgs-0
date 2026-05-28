From: "Jean-Baptiste Giraudeau" <jean-baptiste.giraudeau@ubicast.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/nginx: add read-only option for configFile
Date: Thu, 28 May 2026 13:42:46 +0000
Message-ID: <525211.patch.7768c6141dac@nixpkgs.nixlore.dev>
In-Reply-To: <525211@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211/commits/7768c6141dacdac72b2ff6745f147fee0d45a7d2
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which can be useful for inspection and reuse purposes.
---
 .../services/web-servers/nginx/default.nix       | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index dee1f0f71244..417c1ec255e5 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -320,7 +320,7 @@ let
         ${cfg.appendConfig}
       '';
 
-  configPath = if cfg.enableReload then "/etc/nginx/nginx.conf" else configFile;
+  configPath = if cfg.enableReload then "/etc/nginx/nginx.conf" else cfg.configFile;
 
   execCommand = "${cfg.package}/bin/nginx -c '${configPath}'";
 
@@ -863,6 +863,14 @@ in
         '';
       };
 
+      configFile = mkOption {
+        type = types.path;
+        readOnly = true;
+        description = ''
+          Path to the nginx configuration file.
+        '';
+      };
+
       prependConfig = mkOption {
         type = types.lines;
         default = "";
@@ -1479,6 +1487,8 @@ in
         }
       ) vhostCertNames;
 
+    services.nginx.configFile = configFile;
+
     services.nginx.additionalModules =
       optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
       ++ lib.optional cfg.experimentalZstdSettings pkgs.nginxModules.zstd;
@@ -1624,7 +1634,7 @@ in
           wantedBy = [ "multi-user.target" ] ++ optionals cfg.enableReload sslServices;
           after = optionals cfg.enableReload sslServices;
           before = optionals cfg.enableReload sslOrderRenewServices;
-          restartTriggers = optionals cfg.enableReload [ configFile ];
+          restartTriggers = optionals cfg.enableReload [ cfg.configFile ];
           # Block reloading if not all certs exist yet.
           # Happens when config changes add new vhosts/certs.
           unitConfig = {
@@ -1665,7 +1675,7 @@ in
     );
 
     environment.etc."nginx/nginx.conf" = mkIf cfg.enableReload {
-      source = configFile;
+      source = cfg.configFile;
     };
 
     security.acme.certs =
