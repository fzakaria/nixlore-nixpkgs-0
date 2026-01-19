From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/plantuml-server: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:12 +0000
Message-ID: <481640.patch.6be6d8e37173@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/6be6d8e371734cd3a289488279ca8fd435dc441c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/plantuml-server.nix     | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/plantuml-server.nix b/nixos/modules/services/web-apps/plantuml-server.nix
index 59e8bc94c541..99af2eea56e4 100644
--- a/nixos/modules/services/web-apps/plantuml-server.nix
+++ b/nixos/modules/services/web-apps/plantuml-server.nix
@@ -104,15 +104,6 @@ in
         PLANTUML_STATS = if cfg.plantumlStats then "on" else "off";
         HTTP_AUTHORIZATION = cfg.httpAuthorization;
       };
-      script = ''
-        ${cfg.packages.jdk}/bin/java \
-          -jar ${cfg.packages.jetty}/start.jar \
-            --module=http,ee11-deploy,ee11-jsp \
-            -Djetty.home=${cfg.packages.jetty} \
-            -Djetty.base=${cfg.package} \
-            -Djetty.http.host=${cfg.listenHost} \
-            -Djetty.http.port=${toString cfg.listenPort}
-      '';
 
       serviceConfig = {
         User = cfg.user;
@@ -120,6 +111,16 @@ in
         StateDirectory = mkIf (cfg.home == "/var/lib/plantuml") "plantuml";
         StateDirectoryMode = mkIf (cfg.home == "/var/lib/plantuml") "0750";
 
+        ExecStart = ''
+          ${cfg.packages.jdk}/bin/java \
+            -jar ${cfg.packages.jetty}/start.jar \
+              --module=http,ee11-deploy,ee11-jsp \
+              -Djetty.home=${cfg.packages.jetty} \
+              -Djetty.base=${cfg.package} \
+              -Djetty.http.host=${cfg.listenHost} \
+              -Djetty.http.port=${toString cfg.listenPort}
+        '';
+
         # Hardening
         AmbientCapabilities = [ "" ];
         CapabilityBoundingSet = [ "" ];
