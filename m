From: "Eli Saado" <eli5saado@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart: Use lib.types.path instead of string for credentials
Date: Thu, 26 Nov 2026 20:57:27 +0000
Message-ID: <593840.patch.445490479b81@nixpkgs.nixlore.dev>
In-Reply-To: <593840@nixpkgs.nixlore.dev>
References: <593840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593840/commits/445490479b8150f77fcb75abfece74c6d0384571
X-GitHub-Login: elisaado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the credential option from lib.types.str into lib.types.path to align with other NixOS modules in nixpkgs
---
 nixos/modules/services/mail/stalwart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index d4b3bf801042..f8696e8fc3eb 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -97,7 +97,7 @@ in
         the macros such as
         `%{file:/run/credentials/stalwart.service/VAR_NAME}%`.
       '';
-      type = lib.types.attrsOf lib.types.str;
+      type = lib.types.attrsOf lib.types.path;
       default = { };
       example = {
         user_admin_password = "/run/keys/stalwart_admin_password";
