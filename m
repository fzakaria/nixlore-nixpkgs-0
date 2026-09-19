From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/typedb: section-complete rendered config (loader validates presence)
Date: Sat, 19 Sep 2026 23:13:20 +0000
Message-ID: <565068.patch.8a942458629b@nixpkgs.nixlore.dev>
In-Reply-To: <565068@nixpkgs.nixlore.dev>
References: <565068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565068/commits/8a942458629b60b1327020e2db009fce3d06e0bf
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/typedb.nix | 31 +++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/typedb.nix b/nixos/modules/services/databases/typedb.nix
index d92e126704a2..c5899f1528c1 100644
--- a/nixos/modules/services/databases/typedb.nix
+++ b/nixos/modules/services/databases/typedb.nix
@@ -81,21 +81,48 @@ in
     let
       # The server mandates a config file (it resolves a bare `config.yml`
       # against the executable directory, never CWD defaults), so the
-      # module renders one. CLI flags remain available via extraFlags and
-      # override file values.
+      # module renders one. This mirrors upstream `server/config.yml`
+      # section-complete (the loader validates presence); only the values
+      # below are managed, the rest stay at upstream defaults. CLI flags
+      # remain available via extraFlags and override file values.
       configFile = pkgs.writeText "typedb-config.yml" ''
         server:
           listen-address: "${cfg.listenAddress}"
+          advertise-address:
           http:
             enabled: true
             listen-address: "${cfg.httpListenAddress}"
+            advertise-address:
+          admin:
+            enabled: false
+            socket-path:
+
+          authentication:
+            token-expiration-seconds: 5000
+
+          encryption:
+            enabled: false
+            certificate:
+            certificate-key:
+            ca-certificate:
+
         storage:
           data-directory: "/var/lib/typedb/data"
+          rocksdb:
+            cache-size: 1gb
+            write-buffers-limit: 512mb
+          mvcc:
+            cleanup:
+              enabled: false
+              strategy: eager
+
         logging:
           directory: "/var/log/typedb"
+
         diagnostics:
           monitoring:
             enabled: ${lib.boolToString cfg.diagnosticsMonitoring}
+            port: 4104
           reporting:
             metrics: ${lib.boolToString cfg.diagnosticsReporting}
             errors: ${lib.boolToString cfg.diagnosticsReporting}
