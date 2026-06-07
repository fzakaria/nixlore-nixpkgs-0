From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot_2_3: fix building of `withMySQL = true`
Date: Sun, 07 Jun 2026 13:19:36 +0000
Message-ID: <529130.patch.c5f0886d5491@nixpkgs.nixlore.dev>
In-Reply-To: <529130@nixpkgs.nixlore.dev>
References: <529130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529130/commits/c5f0886d54919e0157bb83fa096d60e6f874a645
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix repl
:b .#pkgs.dovecot_2_3.override { withMySQL = true; }
[...]
checking for mysql_config... NO
checking for mysql_init in -lmysqlclient... no
configure: error: Can't build with MySQL support: libmysqlclient not found
```
It can be built on the `nixos-25.11` branch with `pkgs.dovecot`, so might be an regression on `nixos-26.05`.
---
 pkgs/by-name/do/dovecot/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 7c6c2768f505..e4c430370f2a 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -66,7 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ autoreconfHook ];
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ autoreconfHook ]
+  ++ lib.optionals (withMySQL && lib.strings.versionOlder version "2.4") [ libmysqlclient ];
 
   buildInputs = [
     openssl
@@ -98,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional withLDAP openldap
   ++ lib.optional withPCRE2 pcre2
   ++ lib.optional withUnwind libunwind
-  ++ lib.optional withMySQL libmysqlclient
+  ++ lib.optional (withMySQL && lib.strings.versionAtLeast version "2.4") libmysqlclient
   ++ lib.optional withPgSQL libpq
   ++ lib.optional withSQLite sqlite
   ++ lib.optional withLua lua5_3;
