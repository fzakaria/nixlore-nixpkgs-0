From: "Elias Vasylenko" <elias@vasylenko.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/keycloak: make service conditional on receiving creds
Date: Mon, 19 Jan 2026 20:50:04 +0000
Message-ID: <481753.patch.538ac190b677@nixpkgs.nixlore.dev>
In-Reply-To: <481753@nixpkgs.nixlore.dev>
References: <481753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481753/commits/538ac190b677c07eb44085b7e74f0d88db4f1c58
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keycloak.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
index 6f3b8c42c919..50aec28147f4 100644
--- a/nixos/modules/services/web-apps/keycloak.nix
+++ b/nixos/modules/services/web-apps/keycloak.nix
@@ -757,6 +757,12 @@ in
                 "${cfg.sslCertCredential}:ssl_cert"
                 "${cfg.sslKeyCredential}:ssl_key"
               ];
+            ConditionCredential =
+              secretCreds
+              ++ optionals (cfg.enableSSL) [
+                cfg.sslCertCredential
+                cfg.sslKeyCredential
+              ];
             BindReadOnlyPaths = [
               "%d/ssl_cert:/run/keycloak/ssl/ssl_cert"
               "%d/ssl_key:/run/keycloak/ssl/ssl_key"
