From: "n0099" <n@n0099.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyrus_sasl: add support for MySQL with `auxprop_plugin: sql`
Date: Tue, 18 Nov 2025 07:16:47 +0000
Message-ID: <462806.patch.35bfff50a04f@nixpkgs.nixlore.dev>
In-Reply-To: <462806@nixpkgs.nixlore.dev>
References: <462806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462806/commits/35bfff50a04ffdfa88bf6ae0f94d8aff70d2bb66
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can fix `postfix/smtpd: could not find auxprop plugin, was searching for sql` with https://www.postfix.org/SASL_README.html#auxprop_sql
`makeFlags` are taken from https://github.com/NixOS/nixpkgs/pull/105006

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/cy/cyrus_sasl/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index 16f83afbec07..dbea208e456e 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   openssl,
   openldap,
+  libmysqlclient,
   libkrb5,
   db,
   gettext,
@@ -13,6 +14,7 @@
   fixDarwinDylibNames,
   autoreconfHook,
   enableLdap ? false,
+  enableMySQL ? false,
   buildPackages,
   pruneLibtoolFiles,
   nixosTests,
@@ -68,6 +70,7 @@ stdenv.mkDerivation rec {
     libxcrypt
   ]
   ++ lib.optional enableLdap openldap
+  ++ lib.optional enableMySQL libmysqlclient
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform pam) pam;
 
   configureFlags = [
@@ -78,11 +81,20 @@ stdenv.mkDerivation rec {
     "--enable-shared"
   ]
   ++ lib.optional enableLdap "--with-ldap=${openldap.dev}"
+  ++ lib.optionals enableMySQL [
+    # https://github.com/cyrusimap/cyrus-sasl/blob/ac0c278817a082c625c496ec812318c019e0b96f/docsrc/sasl/installation.rst#build-configuration
+    # https://gitlab.alpinelinux.org/alpine/aports/-/blob/fa9312c830bfabbf3280248682650245a5b37205/main/cyrus-sasl/APKBUILD#L82-86
+    "--enable-sql"
+    "--with-mysql=${libmysqlclient}"
+    "--without-pgsql"
+  ]
   ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
     "--disable-sample"
     "CFLAGS=-DTIME_WITH_SYS_TIME"
   ];
 
+  makeFlags = lib.optionals enableMySQL [ "CFLAGS=-I${libmysqlclient.dev}/include/mysql" ];
+
   env = lib.optionalAttrs stdenv.cc.isGNU {
     NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
   };
