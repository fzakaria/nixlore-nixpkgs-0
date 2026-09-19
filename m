From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] nixos/typedb: render the mandatory server config file
Date: Sat, 19 Sep 2026 23:13:19 +0000
Message-ID: <565068.patch.e2811c25e6e6@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/e2811c25e6e62ba6e22edfe954bf47b50c53cf17
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/typedb.nix | 34 ++++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/databases/typedb.nix b/nixos/modules/services/databases/typedb.nix
index 000f1fbdff4a..d92e126704a2 100644
--- a/nixos/modules/services/databases/typedb.nix
+++ b/nixos/modules/services/databases/typedb.nix
@@ -77,7 +77,31 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
+  config =
+    let
+      # The server mandates a config file (it resolves a bare `config.yml`
+      # against the executable directory, never CWD defaults), so the
+      # module renders one. CLI flags remain available via extraFlags and
+      # override file values.
+      configFile = pkgs.writeText "typedb-config.yml" ''
+        server:
+          listen-address: "${cfg.listenAddress}"
+          http:
+            enabled: true
+            listen-address: "${cfg.httpListenAddress}"
+        storage:
+          data-directory: "/var/lib/typedb/data"
+        logging:
+          directory: "/var/log/typedb"
+        diagnostics:
+          monitoring:
+            enabled: ${lib.boolToString cfg.diagnosticsMonitoring}
+          reporting:
+            metrics: ${lib.boolToString cfg.diagnosticsReporting}
+            errors: ${lib.boolToString cfg.diagnosticsReporting}
+      '';
+    in
+    lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
     networking.firewall = lib.mkIf cfg.openFirewall {
@@ -96,13 +120,7 @@ in
         ExecStart = lib.concatStringsSep " " (
           [
             "${cfg.package}/bin/typedb-server"
-            "--storage.data-directory=/var/lib/typedb/data"
-            "--logging.directory=/var/log/typedb"
-            "--server.listen-address=${cfg.listenAddress}"
-            "--server.http.listen-address=${cfg.httpListenAddress}"
-            "--diagnostics.reporting.metrics=${lib.boolToString cfg.diagnosticsReporting}"
-            "--diagnostics.reporting.errors=${lib.boolToString cfg.diagnosticsReporting}"
-            "--diagnostics.monitoring.enabled=${lib.boolToString cfg.diagnosticsMonitoring}"
+            "--config=${configFile}"
           ]
           ++ cfg.extraFlags
         );
