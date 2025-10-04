From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squashme: fix symlinks
Date: Sat, 04 Oct 2025 10:55:13 +0000
Message-ID: <448514.patch.425b2167cc55@nixpkgs.nixlore.dev>
In-Reply-To: <448514@nixpkgs.nixlore.dev>
References: <448514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448514/commits/425b2167cc5598b2fe8074b2167d34ab8d31d9d6
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/traefik.nix  | 48 ++++++++-----------
 1 file changed, 19 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 27ad89975353..34a6628e0c4b 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -132,24 +132,6 @@ in
       );
     };
 
-    systemd.tmpfiles.settings."10-traefik" = lib.mkMerge [
-      {
-        ${cfg.dataDir}.d = {
-          group = "traefik";
-          mode = "0700";
-          user = "traefik";
-        };
-      }
-      (lib.mkIf (cfg.plugins != [ ]) {
-        "${cfg.dataDir}/plugins-local"."L+".argument = toString (
-          pkgs.symlinkJoin {
-            name = "traefik-plugins";
-            paths = cfg.plugins;
-          }
-        );
-      })
-    ];
-
     systemd.services.traefik = {
       description = "Traefik web server";
       wants = [ "network-online.target" ];
@@ -159,12 +141,25 @@ in
       startLimitBurst = 5;
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
-        ExecStartPre = lib.optional (cfg.environmentFiles != [ ]) (
-          pkgs.writeShellScript "traefik-pre-start-envsubst" ''
-            umask 077
-            ${lib.getExe pkgs.envsubst} -i "${staticConfigFile}" > "${finalStaticConfigFile}"
-          ''
-        );
+        ExecStartPre =
+          lib.optional (cfg.environmentFiles != [ ]) (
+            pkgs.writeShellScript "traefik-pre-start-envsubst" ''
+              umask 077
+              ${lib.getExe pkgs.envsubst} -i "${staticConfigFile}" > "${finalStaticConfigFile}"
+            ''
+          )
+          ++ lib.optional (cfg.plugins != [ ]) (
+            pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
+              ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
+                toString (
+                  pkgs.symlinkJoin {
+                    name = "traefik-plugins";
+                    paths = cfg.plugins;
+                  }
+                )
+              } plugins-local
+            ''
+          );
         ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
         Type = "simple";
         User = "traefik";
@@ -194,9 +189,4 @@ in
 
     users.groups.traefik = { };
   };
-
-  meta.maintainers = with lib.maintainers; [
-    jackr
-    sigmasquadron
-  ];
 }
