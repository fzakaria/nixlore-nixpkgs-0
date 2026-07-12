From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters/fail2ban: correctly concatenate arguments
Date: Sun, 12 Jul 2026 15:27:34 +0000
Message-ID: <541075.patch.447b30402869@nixpkgs.nixlore.dev>
In-Reply-To: <541075@nixpkgs.nixlore.dev>
References: <541075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541075/commits/447b30402869e5ba47e64d8369ef240647db5a5d
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses `lib.concatStringsSep " "` instead of inline optional strings. This had the edge-case that certain newlines were incorrectly inserted, throwing away the arguments right after those empty lines.
Opted to use this solution as several other exporters (e.g. [mysqld](https://github.com/NixOS/nixpkgs/blob/922beff01ebd3959098f6bb4315a6835dd874a0f/nixos/modules/services/monitoring/prometheus/exporters/mysqld.nix#L61)) seem to do this as well.

Resolves #541038
---
 .../prometheus/exporters/fail2ban.nix         | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
index 8e86ccb79605..fe72aabed6ae 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
@@ -9,11 +9,12 @@ let
   cfg = config.services.prometheus.exporters.fail2ban;
 
   inherit (lib)
-    mkOption
-    types
+    concatStringsSep
     getExe
-    optionalString
     mkIf
+    mkOption
+    optionalString
+    types
     ;
 in
 {
@@ -62,16 +63,15 @@ in
     requires = mkIf config.services.fail2ban.enable [ "prometheus-fail2ban-exporter-setup.service" ];
     serviceConfig = {
       DynamicUser = false;
-      ExecStart = ''
-        ${getExe pkgs.prometheus-fail2ban-exporter} \
-          ${optionalString cfg.exitOnError ''--collector.f2b.exit-on-socket-connection-error \''}
-          ${optionalString (cfg.username != null) ''
-            --web.basic-auth.username="${cfg.username}" \
-            --web.basic-auth.password="$(cat ${cfg.passwordFile})" \
-          ''}
-          --web.listen-address="${cfg.host}:${toString cfg.port}" \
-          --collector.f2b.socket=${cfg.fail2banSocket}
-      '';
+      ExecStart = concatStringsSep " " [
+        (getExe pkgs.prometheus-fail2ban-exporter)
+        ''--web.listen-address="${cfg.host}:${toString cfg.port}"''
+        ''--collector.f2b.socket="${cfg.fail2banSocket}"''
+        (optionalString cfg.exitOnError "--collector.f2b.exit-on-socket-connection-error")
+        (optionalString (cfg.username != null)
+          ''--web.basic-auth.username="${cfg.username}" --web.basic-auth.password="$(cat ${cfg.passwordFile})"''
+        )
+      ];
       RestrictAddressFamilies = [
         "AF_INET"
         "AF_INET6"
