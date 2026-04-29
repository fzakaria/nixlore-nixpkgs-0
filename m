From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: mark broken on darwin
Date: Wed, 29 Apr 2026 23:37:41 +0000
Message-ID: <514894.patch.4803c7a36eea@nixpkgs.nixlore.dev>
In-Reply-To: <514894@nixpkgs.nixlore.dev>
References: <514894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514894/commits/4803c7a36eead112b5baa94edc38eb0813369c64
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dovecot 2.4 fails to build with fts_flatcurve and fails to link OpenSSL.
---
 pkgs/by-name/do/dovecot/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 69d843c21e57..f7aa58bae20e 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -203,6 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   meta = {
+    broken = lib.versionAtLeast version "2.4" && stdenv.hostPlatform.isDarwin; # fails to link openssl
     homepage = "https://dovecot.org/";
     description = "Open source IMAP and POP3 email server written with security primarily in mind";
     license = with lib.licenses; [
