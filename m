From: "Arno Vaara" <arnovaara@kirottu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tests/keycloak: Added a test clause for the vault
Date: Sun, 26 Apr 2026 21:02:57 +0000
Message-ID: <513785.patch.0180b2a1588c@nixpkgs.nixlore.dev>
In-Reply-To: <513785@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785/commits/0180b2a1588cc6f84add4feb2287071c3101c098
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a test clause that will make sure the secret was created, and that
the secret is correctly created even if Keycloak is restarted.
---
 nixos/tests/keycloak.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 8c5227dd443e..945554d0642e 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -52,6 +52,9 @@ let
                 plugins = with config.services.keycloak.package.plugins; [
                   keycloak-discord
                 ];
+                vault = {
+                  master_test = "${pkgs.writeText "test" "test"}";
+                };
               };
               environment.systemPackages = with pkgs; [
                 htmlq
@@ -175,6 +178,22 @@ let
             keycloak.succeed(
                 "curl -sSf -H @auth_header '${frontendUrl}/realms/${realm.realm}/protocol/openid-connect/userinfo' | jq -f ${jqCheckUserinfo}"
             )
+
+            ### Vault testing ###
+
+            # Verify that secrets are correctly placed into the runtime directory
+            keycloak.succeed(
+                """[[ "$(cat /run/keycloak/secrets/master_test)" = "test" ]]"""
+            )
+
+            keycloak.succeed(
+                "systemctl restart keycloak.service"
+            )
+
+            # Make sure they are correctly recreated after Keycloak restarts
+            keycloak.succeed(
+                """[[ "$(cat /run/keycloak/secrets/master_test)" = "test" ]]"""
+            )
           '';
       }
     );
