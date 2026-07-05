From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/authelia: use lib.types.externalPath
Date: Sun, 05 Jul 2026 04:38:48 +0000
Message-ID: <538576.patch.7adb50f81402@nixpkgs.nixlore.dev>
In-Reply-To: <538576@nixpkgs.nixlore.dev>
References: <538576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538576/commits/7adb50f8140227acca8caa21c4a6202fafa1f49f
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`secrets.*File` and `settings.log.file_path` now use
`lib.types.externalPath`, which only accepts absolute non-store path
strings. Passing an unquoted path literal (which silently copies its
contents into the Nix store) now fails at evaluation time with a clear
type error instead of being accepted.
---
 nixos/modules/services/security/authelia.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index f8bcc4bb15b9..0ed5e5bdb355 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -76,7 +76,7 @@ let
 
               # required
               jwtSecretFile = mkOption {
-                type = types.nullOr types.path;
+                type = types.nullOr types.externalPath;
                 default = null;
                 description = ''
                   Path to your JWT secret used during identity verificaton.
@@ -84,7 +84,7 @@ let
               };
 
               oidcIssuerPrivateKeyFile = mkOption {
-                type = types.nullOr types.path;
+                type = types.nullOr types.externalPath;
                 default = null;
                 description = ''
                   Path to your private key file used to encrypt OIDC JWTs.
@@ -92,7 +92,7 @@ let
               };
 
               oidcHmacSecretFile = mkOption {
-                type = types.nullOr types.path;
+                type = types.nullOr types.externalPath;
                 default = null;
                 description = ''
                   Path to your HMAC secret used to sign OIDC JWTs.
@@ -100,7 +100,7 @@ let
               };
 
               sessionSecretFile = mkOption {
-                type = types.nullOr types.path;
+                type = types.nullOr types.externalPath;
                 default = null;
                 description = ''
                   Path to your session secret. Only used when redis is used as session storage.
@@ -109,7 +109,7 @@ let
 
               # required
               storageEncryptionKeyFile = mkOption {
-                type = types.nullOr types.path;
+                type = types.nullOr types.externalPath;
                 default = null;
                 description = ''
                   Path to your storage encryption key.
@@ -211,7 +211,7 @@ let
                 };
 
                 file_path = mkOption {
-                  type = types.nullOr types.path;
+                  type = types.nullOr types.externalPath;
                   default = null;
                   example = "/var/log/authelia/authelia.log";
                   description = "File path where the logs will be written. If not set logs are written to stdout.";
@@ -464,8 +464,8 @@ in
               message = ''
                 Authelia requires a JWT Secret and a Storage Encryption Key to work.
                 Either set them like so:
-                services.authelia.${name}.secrets.jwtSecretFile = /my/path/to/jwtsecret;
-                services.authelia.${name}.secrets.storageEncryptionKeyFile = /my/path/to/encryptionkey;
+                services.authelia.${name}.secrets.jwtSecretFile = "/my/path/to/jwtsecret";
+                services.authelia.${name}.secrets.storageEncryptionKeyFile = "/my/path/to/encryptionkey";
                 Or set services.authelia.${name}.secrets.manual = true and provide them yourself via
                 environmentVariables or settingsFiles.
                 Do not include raw secrets in nix settings.
