From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nsd: fix withSystemd = false config
Date: Wed, 11 Feb 2026 22:37:59 +0000
Message-ID: <489566.patch.dd02ce20cc42@nixpkgs.nixlore.dev>
In-Reply-To: <489566@nixpkgs.nixlore.dev>
References: <489566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489566/commits/dd02ce20cc42124751e5e1a88d71dfa35416698e
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, when setting 'withSystemd = false' on x86_64-linux, the
configure step fails:

       > checking for SSL_CTX_set_security_level... yes
       > checking for ERR_load_SSL_strings... yes
       > checking if ERR_load_SSL_strings is deprecated... no
       > checking for pkg-config... no
       > configure: error: pkg-config not found
---
 pkgs/by-name/ns/nsd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsd/package.nix b/pkgs/by-name/ns/nsd/package.nix
index 46f17f508721..b6cf8db8ed3c 100644
--- a/pkgs/by-name/ns/nsd/package.nix
+++ b/pkgs/by-name/ns/nsd/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+ezCz3m6UFgPLfYpGO/EQAhMW/EQV9tEwZqpZDzUteg=";
   };
 
-  nativeBuildInputs = lib.optionals withSystemd [
+  nativeBuildInputs = [
     pkg-config
   ];
 
