From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libgda5: drop
Date: Sun, 25 Oct 2026 16:14:16 +0000
Message-ID: <578874.patch.13f307934f15@nixpkgs.nixlore.dev>
In-Reply-To: <578874@nixpkgs.nixlore.dev>
References: <578874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578874/commits/13f307934f15cb8c3ece8772a445f3bf1d4b3ed6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libgda project has been effectively unmaintained upstream since
December 2023 [1], which I find problematic for a database client
library.

[1] https://gitlab.gnome.org/GNOME/libgda/-/commits/master
---
 pkgs/by-name/li/libgda5/0001-gcc14-fix.patch | 118 ----------------
 pkgs/by-name/li/libgda5/0002-c23-md5c.patch  |  54 --------
 pkgs/by-name/li/libgda5/package.nix          | 135 -------------------
 pkgs/top-level/aliases.nix                   |   1 +
 4 files changed, 1 insertion(+), 307 deletions(-)
 delete mode 100644 pkgs/by-name/li/libgda5/0001-gcc14-fix.patch
 delete mode 100644 pkgs/by-name/li/libgda5/0002-c23-md5c.patch
 delete mode 100644 pkgs/by-name/li/libgda5/package.nix

diff --git a/pkgs/by-name/li/libgda5/0001-gcc14-fix.patch b/pkgs/by-name/li/libgda5/0001-gcc14-fix.patch
deleted file mode 100644
index bbe86fb4cdc4..000000000000
--- a/pkgs/by-name/li/libgda5/0001-gcc14-fix.patch
+++ /dev/null
@@ -1,118 +0,0 @@
-From 37f30a35bea94a86a37fe22adf8e99c20bc6e18b Mon Sep 17 00:00:00 2001
-From: wxt <3264117476@qq.com>
-Date: Tue, 21 Jan 2025 12:26:24 +0800
-Subject: [PATCH] fix gcc14
-
----
- m4/bdb.m4        | 1 +
- m4/firebird.m4   | 2 ++
- m4/ldap.m4       | 1 +
- m4/mdbtools.m4   | 1 +
- m4/mysql.m4      | 2 ++
- m4/oracle.m4     | 1 +
- m4/postgresql.m4 | 1 +
- 7 files changed, 9 insertions(+)
-
-diff --git a/m4/bdb.m4 b/m4/bdb.m4
-index 3f577960a..b7d58b8ea 100644
---- a/m4/bdb.m4
-+++ b/m4/bdb.m4
-@@ -168,6 +168,7 @@ m4_define([_BDB_CHECK_INTERNAL],
- 	                LIBS="$LIBS -L$d/$bdb_loclibdir $db_lib"
-    	                AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <${db_hdr}>
-+#include <stdio.h>
- int main() {
-     printf("%p", db_create);
-     return 0;
-diff --git a/m4/firebird.m4 b/m4/firebird.m4
-index 933962dc8..6d2370a41 100644
---- a/m4/firebird.m4
-+++ b/m4/firebird.m4
-@@ -154,6 +154,7 @@ m4_define([_FIREBIRD_CHECK_INTERNAL],
- 	        LIBS="$LIBS -L$d/$firebird_loclibdir -lfbclient"
-    	        AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <ibase.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", isc_open);
-     return 0;
-@@ -196,6 +197,7 @@ int main() {
- 	        LIBS="$LIBS -L$d/$firebird_loclibdir -lfbembed"
-    	        AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <ibase.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", isc_open);
-     return 0;
-diff --git a/m4/ldap.m4 b/m4/ldap.m4
-index 032533192..77e3b34dd 100644
---- a/m4/ldap.m4
-+++ b/m4/ldap.m4
-@@ -124,6 +124,7 @@ m4_define([_LDAP_CHECK_INTERNAL],
- #include <ldap.h>
- #include <lber.h>
- #include <ldap_schema.h>
-+#include <stdio.h>
- int main() {
-     printf("%p,%p", ldap_initialize, ldap_str2attributetype);
-     printf("%p", ber_free);
-diff --git a/m4/mdbtools.m4 b/m4/mdbtools.m4
-index 7ca5b40c5..054498f7b 100644
---- a/m4/mdbtools.m4
-+++ b/m4/mdbtools.m4
-@@ -141,6 +141,7 @@ m4_define([_MDBTOOLS_CHECK_INTERNAL],
- 	            LIBS="$LIBS -L$d/$mdb_loclibdir -lmdb $mdb_glib_libs"
-    	            AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <mdbtools.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", mdb_open);
-     return 0;
-diff --git a/m4/mysql.m4 b/m4/mysql.m4
-index 535a081a9..5bd9e49b3 100644
---- a/m4/mysql.m4
-+++ b/m4/mysql.m4
-@@ -134,6 +134,7 @@ m4_define([_MYSQL_CHECK_INTERNAL],
-    	                AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <winsock.h>
- #include <mysql.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", mysql_real_connect);
-     return 0;
-@@ -177,6 +178,7 @@ int main() {
- 
-             AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <mysql.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", mysql_real_connect);
-     return 0;
-diff --git a/m4/oracle.m4 b/m4/oracle.m4
-index 2d9003e41..cf5ba8ebd 100644
---- a/m4/oracle.m4
-+++ b/m4/oracle.m4
-@@ -140,6 +140,7 @@ m4_define([_ORACLE_CHECK_INTERNAL],
- 		fi
-    	        AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <oci.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", OCIInitialize);
-     return 0;
-diff --git a/m4/postgresql.m4 b/m4/postgresql.m4
-index 252d9053d..a7e308d1a 100644
---- a/m4/postgresql.m4
-+++ b/m4/postgresql.m4
-@@ -133,6 +133,7 @@ m4_define([_POSTGRES_CHECK_INTERNAL],
- 	                LIBS="$LIBS -L$d/$pg_loclibdir -lpq"
-    	                AC_LINK_IFELSE([AC_LANG_SOURCE([
- #include <libpq-fe.h>
-+#include <stdio.h>
- int main() {
-     printf("%p", PQconnectdb);
-     return 0;
--- 
-2.47.0
-
diff --git a/pkgs/by-name/li/libgda5/0002-c23-md5c.patch b/pkgs/by-name/li/libgda5/0002-c23-md5c.patch
deleted file mode 100644
index 78120aa6238f..000000000000
--- a/pkgs/by-name/li/libgda5/0002-c23-md5c.patch
+++ /dev/null
@@ -1,54 +0,0 @@
---- a/libgda/md5c.c
-+++ b/libgda/md5c.c
-@@ -99,2 +99,2 @@
--void MD5Init (context)
--MD5_CTX *context;                                        /* context */
-+void
-+MD5Init (MD5_CTX *context)
-@@ -116,4 +116,2 @@
--void MD5Update (context, input, inputLen)
--MD5_CTX *context;                                        /* context */
--unsigned char *input;                                /* input block */
--unsigned int inputLen;                     /* length of input block */
-+void
-+MD5Update (MD5_CTX *context, unsigned char *input, unsigned int inputLen)
-@@ -158,3 +156,2 @@
--void MD5Final (digest, context)
--unsigned char digest[16];                         /* message digest */
--MD5_CTX *context;                                       /* context */
-+void
-+MD5Final (unsigned char digest[16], MD5_CTX *context)
-@@ -187,3 +184,2 @@
--static void MD5Transform (state, block)
--UINT4 state[4];
--unsigned char block[64];
-+static void
-+MD5Transform (UINT4 state[4], unsigned char block[64])
-@@ -280,4 +276,2 @@
--static void Encode (output, input, len)
--unsigned char *output;
--UINT4 *input;
--unsigned int len;
-+static void
-+Encode (unsigned char *output, UINT4 *input, unsigned int len)
-@@ -298,4 +292,2 @@
--static void Decode (output, input, len)
--UINT4 *output;
--unsigned char *input;
--unsigned int len;
-+static void
-+Decode (UINT4 *output, unsigned char *input, unsigned int len)
-@@ -312,4 +304,2 @@
--static void MD5_memcpy (output, input, len)
--POINTER output;
--POINTER input;
--unsigned int len;
-+static void
-+MD5_memcpy (POINTER output, POINTER input, unsigned int len)
-@@ -325,4 +315,2 @@
--static void MD5_memset (output, value, len)
--POINTER output;
--int value;
--unsigned int len;
-+static void
-+MD5_memset (POINTER output, int value, unsigned int len)
diff --git a/pkgs/by-name/li/libgda5/package.nix b/pkgs/by-name/li/libgda5/package.nix
deleted file mode 100644
index 15c307a94cbb..000000000000
--- a/pkgs/by-name/li/libgda5/package.nix
+++ /dev/null
@@ -1,135 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  intltool,
-  itstool,
-  libxml2,
-  gtk3,
-  openssl,
-  gettext,
-  gnome,
-  gobject-introspection,
-  vala,
-  libgee,
-  fetchpatch,
-  autoreconfHook,
-  gtk-doc,
-  autoconf-archive,
-  yelp-tools,
-  mysqlSupport ? false,
-  libmysqlclient,
-  postgresSupport ? false,
-  libpq,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libgda";
-  version = "5.2.10";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libgda/${lib.versions.majorMinor finalAttrs.version}/libgda-${finalAttrs.version}.tar.xz";
-    hash = "sha256-b2zfe4BT9VO5B+DIimBk60jPJ1GFLrJDI9zwJ3kjNMg=";
-  };
-
-  patches = [
-    # fix compile error with mysql
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libgda/-/commit/9859479884fad5f39e6c37e8995e57c28b11b1b9.diff";
-      hash = "sha256-G2PS8LkUXj7deofEn8lgpEMbYg4RLB5injS9VRizGpU=";
-    })
-    (fetchpatch {
-      name = "CVE-2021-39359.patch";
-      url = "https://src.fedoraproject.org/rpms/libgda5/raw/72bb769f12e861e27e883dac5fab34f1ba4bd97e/f/bebdffb4de586fb43fd07ac549121f4b22f6812d.patch";
-      hash = "sha256-hIKuY5NEqOzntdlLb541bA4xZU5ypTRmV1u765K6KbM=";
-    })
-
-    # Fix configure detection of features with c99.
-    ./0001-gcc14-fix.patch
-
-    # Fix K&R-style MD5 definitions that fail under C23.
-    ./0002-c23-md5c.patch
-
-    # Fix build with gettext 0.25
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/libgda5/raw/945495e5c6cdd98a5360eff77245421876a97a57/f/gettext.patch";
-      hash = "sha256-DOCsCbx+HLZvlpMgSQrW5YoWl/EhDuQEln18YDqgCVk=";
-    })
-    # Fix conflicting types
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/libgda5/raw/76be2c07cb747ce30cc63da21662abb589814404/f/types.patch";
-      hash = "sha256-LdvDQm7p0uWznBCD8qhJ5h44zNWLmI0BoqYPCeTBN9M=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    itstool
-    gettext
-    gobject-introspection
-    vala
-    autoreconfHook
-    gtk-doc
-    autoconf-archive
-    yelp-tools
-    libpq.pg_config
-  ];
-
-  buildInputs = [
-    gtk3
-    openssl
-    libgee
-  ]
-  ++ lib.optionals mysqlSupport [
-    libmysqlclient
-  ]
-  ++ lib.optionals postgresSupport [
-    libpq
-  ];
-
-  propagatedBuildInputs = [
-    libxml2
-  ];
-
-  configureFlags = [
-    "--with-mysql=${lib.boolToYesNo mysqlSupport}"
-    "--with-postgres=${lib.boolToYesNo postgresSupport}"
-
-    # macOS builds use the sqlite source code that comes with libgda,
-    # as opposed to using the system or brewed sqlite3, which is not supported on macOS,
-    # as mentioned in https://github.com/GNOME/libgda/blob/95eeca4b0470f347c645a27f714c62aa6e59f820/libgda/sqlite/README#L31,
-    # which references the paper https://web.archive.org/web/20100610151539/http://lattice.umiacs.umd.edu/files/functions_tr.pdf
-    # See also https://github.com/Homebrew/homebrew-core/blob/104f9ecd02854a82372b64d63d41356555378a52/Formula/libgda.rb
-    "--enable-system-sqlite=${lib.boolToYesNo (!stdenv.hostPlatform.isDarwin)}"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [ "format" ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libgda";
-      attrPath = "libgda5";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "Database access library";
-    homepage = "https://www.gnome-db.org/";
-    license = with lib.licenses; [
-      # library
-      lgpl2Plus
-      # CLI tools
-      gpl2Plus
-    ];
-    maintainers = [ lib.maintainers.bot-wxt1221 ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4c8596d6d25d..4e71fbd1b29f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1478,6 +1478,7 @@ mapAliases {
   libfpx = throw "libfpx has been removed as it was unmaintained in Nixpkgs and had known vulnerabilities"; # Added 2025-05-20
   libFS = libfs; # Added 2026-02-04
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
+  libgda5 = throw "'libgda5' has been removed as it was unmaintained upstream, which is problematic for a database client library"; # Added 2026-10-25
   libgda = throw "'libgda' has been renamed to/replaced by 'libgda5'"; # Converted to throw 2025-10-27
   libgdamm = throw "'libgdamm' has been removed due to being archived upstream."; # Added 2026-10-24
   libgdata = throw "'libgdata' has been removed due to being archived upstream."; # Added 2026-05-29
