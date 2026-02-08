From: "gerandios" <gerandios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply formatting fixes
Date: Sun, 08 Feb 2026 10:34:56 +0000
Message-ID: <488271.patch.9fead811c476@nixpkgs.nixlore.dev>
In-Reply-To: <488271@nixpkgs.nixlore.dev>
References: <488271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488271/commits/9fead811c47632c233560789651e613cf5d07bea
X-GitHub-Login: gerandios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/authelia.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index c2392670320b..754f9ed408c4 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -297,19 +297,21 @@ in
               default_2fa_method = "totp";
               log.level = "debug";
               server.disable_healthcheck = true;
-              
+
               # Minimal session configuration example
               session = {
                 name = "authelia_session";
                 secret = "YOUR_SESSION_SECRET";
                 expiration = "1h";
                 inactivity = "5m";
-                cookies = [{
-                  domain = "example.com";
-                  authelia_url = "https://auth.example.com";
-                }];
+                cookies = [
+                  {
+                    domain = "example.com";
+                    authelia_url = "https://auth.example.com";
+                  }
+                ];
               };
-              
+
               authentication_backend.file.path = "/var/lib/authelia/users_database.yml";
               access_control.default_policy = "deny";
             };
