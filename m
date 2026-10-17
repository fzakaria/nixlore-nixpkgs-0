From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: fix shellcheck issue
Date: Sat, 17 Oct 2026 18:15:59 +0000
Message-ID: <575348.patch.6784ec395f73@nixpkgs.nixlore.dev>
In-Reply-To: <575348@nixpkgs.nixlore.dev>
References: <575348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575348/commits/6784ec395f7321d8be114e9d8168dc43d8fd9480
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/lldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index 1c02f996005d..73768daa0459 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -269,7 +269,7 @@ in
       # and if not, bootstrap a secret in `/var/lib/lldap/jwt_secret_file` and give that to lldap.
       script =
         lib.optionalString (!cfg.settings ? jwt_secret) ''
-          if [[ -z "$LLDAP_JWT_SECRET_FILE" ]] && [[ -z "$LLDAP_JWT_SECRET" ]]; then
+          if [[ -z "''${LLDAP_JWT_SECRET_FILE:-}" ]] && [[ -z "''${LLDAP_JWT_SECRET:-}" ]]; then
             if [[ ! -e "./jwt_secret_file" ]]; then
               ${lib.getExe pkgs.openssl} rand -base64 -out ./jwt_secret_file 32
             fi
