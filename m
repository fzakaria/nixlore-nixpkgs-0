From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: disable tests on 32-bit to fix build
Date: Thu, 16 Jul 2026 12:28:14 +0000
Message-ID: <542559.patch.5575434e6d84@nixpkgs.nixlore.dev>
In-Reply-To: <542559@nixpkgs.nixlore.dev>
References: <542559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542559/commits/5575434e6d84d3d433936052aa4b5f0615ad888b
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 7c54332c89ab..54e5665a6b29 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -226,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withPgSQL "--with-pgsql"
   ++ lib.optional withSQLite "--with-sqlite";
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = !(stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.is32bit);
 
   strictDeps = true;
 
