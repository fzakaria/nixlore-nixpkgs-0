From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.smbclient: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 16:03:33 +0000
Message-ID: <524079.patch.1ac91f69afbd@nixpkgs.nixlore.dev>
In-Reply-To: <524079@nixpkgs.nixlore.dev>
References: <524079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524079/commits/1ac91f69afbd21d2f339e1daf2f5bffdbb40a158
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/smbclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
index 689cc94b61c8..7b24722ec623 100644
--- a/pkgs/development/php-packages/smbclient/default.nix
+++ b/pkgs/development/php-packages/smbclient/default.nix
@@ -10,7 +10,7 @@ buildPecl {
   sha256 = "sha256-Hmp0RWOqxwCBXlca2YsRNahOhA1E5qxnmXSUx4Cpzec=";
 
   # TODO: remove this when upstream merges a fix - https://github.com/eduardok/libsmbclient-php/pull/66
-  LIBSMBCLIENT_INCDIR = "${samba.dev}/include/samba-4.0";
+  env.LIBSMBCLIENT_INCDIR = "${samba.dev}/include/samba-4.0";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ samba ];
