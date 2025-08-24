From: "David Kowis" <david@kow.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asterisk: adding override to enable postgresql support
Date: Sun, 24 Aug 2025 07:41:56 +0000
Message-ID: <436393.patch.5de09bfc4c08@nixpkgs.nixlore.dev>
In-Reply-To: <436393@nixpkgs.nixlore.dev>
References: <436393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436393/commits/5de09bfc4c08dbd4f720dd6074c4c83e39c44b3e
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/asterisk/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index bf048d5f4bda..7ced1cfb4ac9 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -33,6 +33,8 @@
   withOpus ? true,
   ldapSupport ? false,
   openldap,
+  postgresqlSupport ? false,
+  postgresql,
 }:
 
 let
@@ -45,7 +47,8 @@ let
     }:
     stdenv.mkDerivation {
       inherit version;
-      pname = "asterisk" + lib.optionalString ldapSupport "-ldap";
+      pname =
+        "asterisk" + lib.optionalString ldapSupport "-ldap" + lib.optionalString postgresqlSupport "-psql";
 
       buildInputs = [
         jansson
@@ -70,13 +73,18 @@ let
         opusfile
         libogg
       ]
-      ++ lib.optionals ldapSupport [ openldap ];
+      ++ lib.optionals ldapSupport [ openldap ]
+      ++ lib.optionals postgresqlSupport [ postgresql ];
+
       nativeBuildInputs = [
         util-linux
         pkg-config
         autoconf
         libtool
         automake
+      ]
+      ++ lib.optionals postgresqlSupport [
+        postgresql.pg_config
       ];
 
       patches = [
@@ -130,6 +138,9 @@ let
         "--with-lua=${lua}/lib"
         "--with-pjproject-bundled"
         "--with-externals-cache=$(PWD)/externals_cache"
+      ]
+      ++ lib.optionals postgresqlSupport [
+        "--with-postgres"
       ];
 
       preBuild = ''
