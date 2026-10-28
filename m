From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gradient: only set database url if managing postgres
Date: Wed, 28 Oct 2026 02:36:32 +0000
Message-ID: <579900.patch.83ce84a70743@nixpkgs.nixlore.dev>
In-Reply-To: <579900@nixpkgs.nixlore.dev>
References: <579900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579900/commits/83ce84a70743e48e9e31f804637b16eafff01f1a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gradient/default.nix                      | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
index af8f06b49194..f07f08974968 100644
--- a/nixos/modules/services/continuous-integration/gradient/default.nix
+++ b/nixos/modules/services/continuous-integration/gradient/default.nix
@@ -310,15 +310,19 @@ in
 
     services = {
       gradient = {
-        environmentVariables = lib.mapAttrs (_: lib.mkDefault) {
-          GRADIENT_LISTEN_ADDR = "127.0.0.1";
-          GRADIENT_PORT = 3000;
-          GRADIENT_USE_TLS = true;
-          GRADIENT_BASE_DIR = "/var/lib/gradient";
-          GRADIENT_SERVE_URL = "http${lib.optionalString (isTrue env.GRADIENT_USE_TLS) "s"}://${cfg.domain}";
-          GRADIENT_FRONTEND_URL = env.GRADIENT_SERVE_URL;
-          GRADIENT_DATABASE_URL = "postgresql://gradient@localhost/gradient?host=/run/postgresql";
-        };
+        environmentVariables = lib.mapAttrs (_: lib.mkDefault) (
+          {
+            GRADIENT_LISTEN_ADDR = "127.0.0.1";
+            GRADIENT_PORT = 3000;
+            GRADIENT_USE_TLS = true;
+            GRADIENT_BASE_DIR = "/var/lib/gradient";
+            GRADIENT_SERVE_URL = "http${lib.optionalString (isTrue env.GRADIENT_USE_TLS) "s"}://${cfg.domain}";
+            GRADIENT_FRONTEND_URL = env.GRADIENT_SERVE_URL;
+          }
+          // lib.optionalAttrs (cfg.postgres.enable) {
+            GRADIENT_DATABASE_URL = "postgresql://gradient@localhost/gradient?host=/run/postgresql";
+          }
+        );
 
         state = lib.mkIf localWorker {
           teams.server = {
