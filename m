From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/prometheus-exporters/fail2ban: fix argument and secret handling
Date: Wed, 26 Aug 2026 11:50:04 +0000
Message-ID: <556710.patch.234f7c97d3e6@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710/commits/234f7c97d3e6dc87e12dc829886207c8739c91f5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/exporters/fail2ban.nix         | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
index 60bc25f88e2f..9bec4bd56995 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fail2ban.nix
@@ -14,6 +14,7 @@ let
     getExe
     optionalString
     mkIf
+    boolToString
     ;
 in
 {
@@ -63,21 +64,29 @@ in
       SupplementaryGroups = [
         config.systemd.sockets.fail2ban.socketConfig.SocketGroup
       ];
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
       RestrictAddressFamilies = [
         "AF_INET"
         "AF_INET6"
         "AF_UNIX"
       ];
+      LoadCredential = mkIf (cfg.passwordFile != null) [
+        "web-basic-auth-password:${cfg.passwordFile}"
+      ];
+    };
+
+    environment = {
+      F2B_COLLECTOR_SOCKET = cfg.fail2banSocket;
+      F2B_EXIT_ON_SOCKET_CONN_ERROR = boolToString cfg.exitOnError;
+      F2B_WEB_LISTEN_ADDRESS = "${cfg.host}:${toString cfg.port}";
+      F2B_WEB_BASICAUTH_USER = mkIf (cfg.username != null) cfg.username;
     };
+
+    script = ''
+      ${optionalString (cfg.passwordFile != null) ''
+        export F2B_WEB_BASICAUTH_PASS="$(<"$CREDENTIALS_DIRECTORY/web-basic-auth-password")"
+      ''}
+
+      exec ${getExe pkgs.prometheus-fail2ban-exporter}
+    '';
   };
 }
