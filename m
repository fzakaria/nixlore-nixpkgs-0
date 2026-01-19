From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nixos/kthxbye: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:54 +0000
Message-ID: <481641.patch.1b6e29bb5fc3@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/1b6e29bb5fc3ed5c60fd76211e02b072f3358dc2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/kthxbye.nix | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/monitoring/kthxbye.nix b/nixos/modules/services/monitoring/kthxbye.nix
index e2232597736a..3e301eb7cfbe 100644
--- a/nixos/modules/services/monitoring/kthxbye.nix
+++ b/nixos/modules/services/monitoring/kthxbye.nix
@@ -137,23 +137,23 @@ in
     systemd.services.kthxbye = {
       description = "kthxbye Alertmanager ack management daemon";
       wantedBy = [ "multi-user.target" ];
-      script = ''
-        ${cfg.package}/bin/kthxbye \
-          -alertmanager.timeout ${cfg.alertmanager.timeout} \
-          -alertmanager.uri ${cfg.alertmanager.uri} \
-          -extend-by ${cfg.extendBy} \
-          -extend-if-expiring-in ${cfg.extendIfExpiringIn} \
-          -extend-with-prefix ${cfg.extendWithPrefix} \
-          -interval ${cfg.interval} \
-          -listen ${cfg.listenAddress}:${toString cfg.port} \
-          ${lib.optionalString cfg.logJSON "-log-json"} \
-          ${lib.optionalString (cfg.maxDuration != null) "-max-duration ${cfg.maxDuration}"} \
-          ${lib.concatStringsSep " " cfg.extraOptions}
-      '';
       serviceConfig = {
         Type = "simple";
         DynamicUser = true;
         Restart = "on-failure";
+        ExecStart = ''
+          ${cfg.package}/bin/kthxbye \
+            -alertmanager.timeout ${cfg.alertmanager.timeout} \
+            -alertmanager.uri ${cfg.alertmanager.uri} \
+            -extend-by ${cfg.extendBy} \
+            -extend-if-expiring-in ${cfg.extendIfExpiringIn} \
+            -extend-with-prefix ${cfg.extendWithPrefix} \
+            -interval ${cfg.interval} \
+            -listen ${cfg.listenAddress}:${toString cfg.port} \
+            ${lib.optionalString cfg.logJSON "-log-json"} \
+            ${lib.optionalString (cfg.maxDuration != null) "-max-duration ${cfg.maxDuration}"} \
+            ${lib.concatStringsSep " " cfg.extraOptions}
+        '';
       };
     };
 
