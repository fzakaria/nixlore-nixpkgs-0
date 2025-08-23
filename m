From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add sslEcdhCurve option
Date: Sat, 23 Aug 2025 00:27:39 +0000
Message-ID: <436027.patch.42889f5c1f80@nixpkgs.nixlore.dev>
In-Reply-To: <436027@nixpkgs.nixlore.dev>
References: <436027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436027/commits/42889f5c1f80a366c10115f9901ef49b17195233
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6be3703d91da..10a7eec3f278 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -207,11 +207,11 @@ let
                 if cfg.sslDhparam == true then config.security.dhparams.params.nginx.path else cfg.sslDhparam
               };"
             }
+            ${optionalString (cfg.sslEcdhCurve != null) "ssl_conf_command Groups \"${cfg.sslEcdhCurve}\";"}
 
             ${optionalString cfg.recommendedTlsSettings ''
               # Consider https://ssl-config.mozilla.org/#server=nginx&config=intermediate as the lower bound
 
-              ssl_conf_command Groups "X25519MLKEM768:X25519:P-256:P-384";
               ssl_session_timeout 1d;
               ssl_session_cache shared:SSL:10m;
               # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
@@ -988,6 +988,13 @@ in
         description = "Path to DH parameters file, or `true` to generate with `security.dhparms.params.nginx`.";
       };
 
+      sslEcdhCurve = mkOption {
+        type = types.nullOr types.str;
+        default = "X25519MLKEM768:X25519:P-256:P-384";
+        example = "X25519MLKEM768";
+        description = "Supported groups for TLS key exchange.";
+      };
+
       proxyResolveWhileRunning = mkOption {
         type = types.bool;
         default = false;
