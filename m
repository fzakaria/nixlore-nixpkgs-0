From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pgpool: add ldap and memcached feature flags
Date: Wed, 28 Jan 2026 23:43:59 +0000
Message-ID: <484902.patch.79dc1d6805c2@nixpkgs.nixlore.dev>
In-Reply-To: <484902@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902/commits/79dc1d6805c2c7be0056a47be6bcaac32975026c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgpool/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index 9c2b1e6dfc40..a6b4b6ea5d11 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -5,12 +5,16 @@
   bison,
   fetchFromGitHub,
   flex,
+  libmemcached,
   libpq,
   libxcrypt,
+  openldap,
   openssl,
   pam,
   versionCheckHook,
-  withPam ? true,
+  enableLdap ? true,
+  enableMemcached ? true,
+  enablePam ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,7 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
     openssl
   ]
-  ++ lib.optional withPam pam;
+  ++ lib.optional enableLdap openldap
+  ++ lib.optional enableMemcached libmemcached
+  ++ lib.optional enablePam pam;
 
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals (stdenv.cc.isClang) [
@@ -61,7 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
     (lib.withFeature true "openssl")
-    (lib.withFeature withPam "pam")
+    (lib.withFeature enableLdap "ldap")
+    (lib.withFeature enablePam "pam")
+    (lib.withFeatureAs enableMemcached "memcached" (lib.getDev libmemcached))
   ];
 
   installFlags = [
