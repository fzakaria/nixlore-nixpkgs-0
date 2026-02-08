From: "gerandios" <gerandios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/authelia: add minimal working example for settings
Date: Sun, 08 Feb 2026 10:46:37 +0000
Message-ID: <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <488274@nixpkgs.nixlore.dev>
References: <488274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488274/commits/95380db4b7f77fead06c7438ac7d044d4d8ce16f
X-GitHub-Login: gerandios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/authelia.nix | 33 ++++++++++----------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index 059337e3a425..754f9ed408c4 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -297,24 +297,25 @@ in
               default_2fa_method = "totp";
               log.level = "debug";
               server.disable_healthcheck = true;
+
+              # Minimal session configuration example
+              session = {
+                name = "authelia_session";
+                secret = "YOUR_SESSION_SECRET";
+                expiration = "1h";
+                inactivity = "5m";
+                cookies = [
+                  {
+                    domain = "example.com";
+                    authelia_url = "https://auth.example.com";
+                  }
+                ];
+              };
+
+              authentication_backend.file.path = "/var/lib/authelia/users_database.yml";
+              access_control.default_policy = "deny";
             };
           };
-          preprod = {
-            enable = false;
-            secrets.storageEncryptionKeyFile = "/mnt/pre-prod/authelia/storageEncryptionKeyFile";
-            secrets.jwtSecretFile = "/mnt/pre-prod/jwtSecretFile";
-            settings = {
-              theme = "dark";
-              default_2fa_method = "webauthn";
-              server.host = "0.0.0.0";
-            };
-          };
-          test.enable = true;
-          test.secrets.manual = true;
-          test.settings.theme = "grey";
-          test.settings.server.disable_healthcheck = true;
-          test.settingsFiles = [ "/mnt/test/authelia" "/mnt/test-authelia.conf" ];
-          };
         }
       '';
     };
