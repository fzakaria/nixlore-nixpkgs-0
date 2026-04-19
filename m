From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus-sasl: fix Darwin build by setting `-std=gnu17` on Clang
Date: Sun, 19 Apr 2026 10:19:30 +0000
Message-ID: <511344.patch.fb1b954dabd5@nixpkgs.nixlore.dev>
In-Reply-To: <511344@nixpkgs.nixlore.dev>
References: <511344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511344/commits/fb1b954dabd58ebcdd840902eaf066a035ea74aa
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/cy/cyrus_sasl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index dbea208e456e..b615a4ecdde3 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
     "--enable-login"
     "--enable-shared"
   ]
+  ++ lib.optional stdenv.cc.isClang "CFLAGS=-std=gnu17"
   ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
   ++ lib.optionals enableMySQL [
     # https://github.com/cyrusimap/cyrus-sasl/blob/ac0c278817a082c625c496ec812318c019e0b96f/docsrc/sasl/installation.rst#build-configuration
