From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libdbi-drivers{,-base}: rename from libdbiDrivers{,Base}
Date: Sun, 08 Feb 2026 21:06:20 +0000
Message-ID: <488484.patch.ad60ee44067b@nixpkgs.nixlore.dev>
In-Reply-To: <488484@nixpkgs.nixlore.dev>
References: <488484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488484/commits/ad60ee44067bb9dbd70509baa7b940847fdc8f8f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammu/package.nix             |  4 +-
 pkgs/by-name/gn/gnucash/package.nix           | 10 +-
 ...drivers-0.9.0-470b58e15-wait-include.patch | 23 +++++
 ...-drivers-0.9.0-9f378826-compare-type.patch | 22 +++++
 ...libdbi-drivers-0.9.0-buffer_overflow.patch | 11 +++
 .../libdbi-drivers-0.9.0-function-types.patch | 32 +++++++
 pkgs/by-name/li/libdbi-drivers/package.nix    | 95 +++++++++++++++++++
 ...drivers-0.9.0-470b58e15-wait-include.patch | 23 -----
 ...-drivers-0.9.0-9f378826-compare-type.patch | 22 -----
 ...libdbi-drivers-0.9.0-buffer_overflow.patch | 11 ---
 .../libdbi-drivers-0.9.0-function-types.patch | 32 -------
 pkgs/by-name/li/libdbiDrivers/package.nix     | 95 -------------------
 pkgs/top-level/aliases.nix                    |  2 +
 pkgs/top-level/all-packages.nix               |  2 +-
 14 files changed, 193 insertions(+), 191 deletions(-)
 create mode 100644 pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
 create mode 100644 pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
 create mode 100644 pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-buffer_overflow.patch
 create mode 100644 pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-function-types.patch
 create mode 100644 pkgs/by-name/li/libdbi-drivers/package.nix
 delete mode 100644 pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
 delete mode 100644 pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
 delete mode 100644 pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-buffer_overflow.patch
 delete mode 100644 pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-function-types.patch
 delete mode 100644 pkgs/by-name/li/libdbiDrivers/package.nix

diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 755dd55ee684..cbfa4693de95 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -15,7 +15,7 @@
   dialog,
   dbiSupport ? false,
   libdbi ? null,
-  libdbiDrivers ? null,
+  libdbi-drivers ? null,
   postgresSupport ? false,
   libpq ? null,
 }:
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals dbiSupport [
     libdbi
-    libdbiDrivers
+    libdbi-drivers
   ]
   ++ lib.optionals postgresSupport [ libpq ];
 
diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 5fb43dfdf35e..fdd40328aac5 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -15,7 +15,7 @@
   gwenhywfar,
   icu,
   libdbi,
-  libdbiDrivers,
+  libdbi-drivers,
   libofx,
   libsecret,
   libxml2,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     # https://github.com/Gnucash/gnucash/commit/e680a87a66b8ec17132f186e222cbc94ad52b3d0
-    GNC_DBD_DIR = "${libdbiDrivers}/lib/dbd";
+    GNC_DBD_DIR = "${libdbi-drivers}/lib/dbd";
 
     # this needs to be an environment variable and not a cmake flag to suppress
     # guile warning
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     gwenhywfar
     icu
     libdbi
-    libdbiDrivers
+    libdbi-drivers
     libofx
     libsecret
     libxml2
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     find . -name '._*' -type f -delete
 
     substituteInPlace bindings/python/__init__.py \
-      --subst-var-by gnc_dbd_dir "${libdbiDrivers}/lib/dbd" \
+      --subst-var-by gnc_dbd_dir "${libdbi-drivers}/lib/dbd" \
       --subst-var-by gsettings_schema_dir ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"};
   '';
 
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       # documentation
       --prefix XDG_DATA_DIRS : ${finalAttrs.passthru.docs}/share
       # db drivers location
-      --set GNC_DBD_DIR ${libdbiDrivers}/lib/dbd
+      --set GNC_DBD_DIR ${libdbi-drivers}/lib/dbd
       # gsettings schema location on Nix
       --set GSETTINGS_SCHEMA_DIR ${glib.makeSchemaPath "$out" "gnucash-${finalAttrs.version}"}
     )
diff --git a/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
new file mode 100644
index 000000000000..ff507774852d
--- /dev/null
+++ b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
@@ -0,0 +1,23 @@
+commit 470b58e15dc6f406899b1695aec7fc98986b8f14
+Author: Jan Engelhardt <jengelh@inai.de>
+Date:   Fri Jan 27 09:56:44 2017 +0100
+
+    build: resolve compiler warning for wait(2)
+    
+    src/unit.c: In function "wait_for_child_process":
+    src/unit.c:229:5: warning: implicit declaration of function "wait" [-Wimplicit-function-declaration]
+         wait(&status);
+
+diff --git a/tests/cgreen/src/unit.c b/tests/cgreen/src/unit.c
+index 7753ff1..bdd236f 100644
+--- a/tests/cgreen/src/unit.c
++++ b/tests/cgreen/src/unit.c
+@@ -9,6 +9,7 @@
+ #include <stdarg.h>
+ #include <unistd.h>
+ #include <signal.h>
++#include <sys/wait.h>
+ 
+ enum {test_function, test_suite};
+ 
+
diff --git a/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
new file mode 100644
index 000000000000..2da73adb2d2e
--- /dev/null
+++ b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
@@ -0,0 +1,22 @@
+commit 9f3788269befd2e4290eef1df4b014bc2385d801
+Author: Jan Engelhardt <jengelh@inai.de>
+Date:   Sat Sep 7 22:51:05 2013 +0200
+
+    build: resolve rpmlint aborting due to bad code
+
+diff --git a/tests/cgreen/src/constraint.c b/tests/cgreen/src/constraint.c
+index c19c0dd..b0fbfb8 100644
+--- a/tests/cgreen/src/constraint.c
++++ b/tests/cgreen/src/constraint.c
+@@ -164,8 +164,8 @@ static void test_want_double(Constraint *constraint, const char *function, intpt
+ }
+ 
+ static int compare_using_matcher(Constraint *constraint, intptr_t actual) {
+-	int (*matches)(const void*) = constraint->expected;
+-    return matches(actual);
++	int (*matches)(const void*) = (void *)(intptr_t)constraint->expected;
++    return matches((void *)actual);
+ }
+ 
+ static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
+
diff --git a/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-buffer_overflow.patch b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-buffer_overflow.patch
new file mode 100644
index 000000000000..1891c1a143ba
--- /dev/null
+++ b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-buffer_overflow.patch
@@ -0,0 +1,11 @@
+--- a/drivers/sqlite3/dbd_sqlite3.c
++++ b/drivers/sqlite3/dbd_sqlite3.c
+@@ -1451,7 +1451,7 @@ static int getTables(char** tables, int
+ 		    break;
+ 		  }
+ 
+-		  word_lower[item-start+1];
++		  char word_lower[item-start+1];
+ 		  strncpy(word_lower,start,item-start);
+ 		  word_lower[item-start] = '\0';
+ 		  int i = 0;
diff --git a/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-function-types.patch b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-function-types.patch
new file mode 100644
index 000000000000..7632a7f5b900
--- /dev/null
+++ b/pkgs/by-name/li/libdbi-drivers/libdbi-drivers-0.9.0-function-types.patch
@@ -0,0 +1,32 @@
+diff --git a/tests/cgreen/src/constraint.c b/tests/cgreen/src/constraint.c
+index 56c3625..d8972bb 100644
+--- a/tests/cgreen/src/constraint.c
++++ b/tests/cgreen/src/constraint.c
+@@ -22,7 +22,7 @@ static double unbox_double(intptr_t box);
+ static double as_double(intptr_t box);
+ 
+ static int compare_using_matcher(Constraint *constraint, intptr_t actual);
+-static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t actual, const char *test_file, int test_line, TestReporter *reporter);
++static void test_with_matcher(Constraint *constraint, const char *function, intptr_t actual, const char *test_file, int test_line, TestReporter *reporter);
+ 
+ 
+ void destroy_constraint(void *abstract) {
+@@ -168,15 +168,14 @@ static int compare_using_matcher(Constraint *constraint, intptr_t actual) {
+     return matches((void *)actual);
+ }
+ 
+-static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
++static void test_with_matcher(Constraint *constraint, const char *function, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
+     (*reporter->assert_true)(
+             reporter,
+             test_file,
+             test_line,
+             (*constraint->compare)(constraint, matcher_function),
+-            "Wanted parameter [%s] to match [%s] in function [%s]",
++            "Wanted parameter [%s] to match [nil] in function [%s]",
+             constraint->parameter,
+-            matcher_name,
+             function);
+ }
+ 
+
diff --git a/pkgs/by-name/li/libdbi-drivers/package.nix b/pkgs/by-name/li/libdbi-drivers/package.nix
new file mode 100644
index 000000000000..2e4640e85f89
--- /dev/null
+++ b/pkgs/by-name/li/libdbi-drivers/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libdbi,
+  withMysql ? true,
+  libmysqlclient,
+  withSqlite ? true,
+  sqlite,
+  withLibpg ? true,
+  libpq,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdbi-drivers";
+  version = "0.9.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libdbi-drivers/libdbi-drivers-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Q9LqzVc6T6/ylvqSXdl/vyrtvxrjXGJjR4IQxhAEyFQ=";
+  };
+
+  buildInputs = [
+    libdbi
+    sqlite
+  ]
+  ++ lib.optional withMysql libmysqlclient;
+
+  patches = [
+    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/24f48b86c8988ee3aaebc5f303d71e9d789f77b6
+    ./libdbi-drivers-0.9.0-buffer_overflow.patch
+    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/470b58e15dc6f406899b1695aec7fc98986b8f14
+    ./libdbi-drivers-0.9.0-470b58e15-wait-include.patch
+    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/9f3788269befd2e4290eef1df4b014bc2385d801
+    ./libdbi-drivers-0.9.0-9f378826-compare-type.patch
+    # fix function pointer type mismatches in tests
+    ./libdbi-drivers-0.9.0-function-types.patch
+  ];
+
+  postPatch = ''
+    sed -i '/SQLITE3_LIBS/ s/-lsqlite/-lsqlite3/' configure;
+  '';
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--disable-docs"
+    "--enable-libdbi"
+    "--with-dbi-incdir=${libdbi}/include"
+    "--with-dbi-libdir=${libdbi}/lib"
+  ]
+  ++ lib.optionals withMysql [
+    "--with-mysql"
+    "--with-mysql-incdir=${lib.getDev libmysqlclient}/include/mysql"
+    "--with-mysql-libdir=${libmysqlclient}/lib/mysql"
+  ]
+  ++ lib.optionals withSqlite [
+    "--with-sqlite3"
+    "--with-sqlite3-incdir=${sqlite.dev}/include/sqlite"
+    "--with-sqlite3-libdir=${sqlite.out}/lib/sqlite"
+  ]
+  ++ lib.optionals withLibpg [
+    "--with-pgsql"
+    "--with-pgsql-incdir=${libpq.dev}/include"
+    "--with-pgsql-libdir=${libpq}/lib/"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isClang [
+      "-Wno-error=incompatible-function-pointer-types"
+      "-Wno-error=int-conversion"
+    ]
+  );
+
+  installFlags = [ "DESTDIR=\${out}" ];
+
+  postInstall = ''
+    mv $out/$out/* $out
+    DIR=$out/$out
+    while rmdir $DIR 2>/dev/null; do
+      DIR="$(dirname "$DIR")"
+    done
+
+    # Remove the unneeded var/lib directories
+    rm -rf $out/var
+  '';
+
+  meta = {
+    homepage = "https://libdbi-drivers.sourceforge.net/";
+    description = "Database drivers for libdbi";
+    platforms = lib.platforms.all;
+    license = lib.licenses.lgpl21;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch b/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
deleted file mode 100644
index ff507774852d..000000000000
--- a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-470b58e15-wait-include.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-commit 470b58e15dc6f406899b1695aec7fc98986b8f14
-Author: Jan Engelhardt <jengelh@inai.de>
-Date:   Fri Jan 27 09:56:44 2017 +0100
-
-    build: resolve compiler warning for wait(2)
-    
-    src/unit.c: In function "wait_for_child_process":
-    src/unit.c:229:5: warning: implicit declaration of function "wait" [-Wimplicit-function-declaration]
-         wait(&status);
-
-diff --git a/tests/cgreen/src/unit.c b/tests/cgreen/src/unit.c
-index 7753ff1..bdd236f 100644
---- a/tests/cgreen/src/unit.c
-+++ b/tests/cgreen/src/unit.c
-@@ -9,6 +9,7 @@
- #include <stdarg.h>
- #include <unistd.h>
- #include <signal.h>
-+#include <sys/wait.h>
- 
- enum {test_function, test_suite};
- 
-
diff --git a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch b/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
deleted file mode 100644
index 2da73adb2d2e..000000000000
--- a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-9f378826-compare-type.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-commit 9f3788269befd2e4290eef1df4b014bc2385d801
-Author: Jan Engelhardt <jengelh@inai.de>
-Date:   Sat Sep 7 22:51:05 2013 +0200
-
-    build: resolve rpmlint aborting due to bad code
-
-diff --git a/tests/cgreen/src/constraint.c b/tests/cgreen/src/constraint.c
-index c19c0dd..b0fbfb8 100644
---- a/tests/cgreen/src/constraint.c
-+++ b/tests/cgreen/src/constraint.c
-@@ -164,8 +164,8 @@ static void test_want_double(Constraint *constraint, const char *function, intpt
- }
- 
- static int compare_using_matcher(Constraint *constraint, intptr_t actual) {
--	int (*matches)(const void*) = constraint->expected;
--    return matches(actual);
-+	int (*matches)(const void*) = (void *)(intptr_t)constraint->expected;
-+    return matches((void *)actual);
- }
- 
- static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
-
diff --git a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-buffer_overflow.patch b/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-buffer_overflow.patch
deleted file mode 100644
index 1891c1a143ba..000000000000
--- a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-buffer_overflow.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/drivers/sqlite3/dbd_sqlite3.c
-+++ b/drivers/sqlite3/dbd_sqlite3.c
-@@ -1451,7 +1451,7 @@ static int getTables(char** tables, int
- 		    break;
- 		  }
- 
--		  word_lower[item-start+1];
-+		  char word_lower[item-start+1];
- 		  strncpy(word_lower,start,item-start);
- 		  word_lower[item-start] = '\0';
- 		  int i = 0;
diff --git a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-function-types.patch b/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-function-types.patch
deleted file mode 100644
index 7632a7f5b900..000000000000
--- a/pkgs/by-name/li/libdbiDrivers/libdbi-drivers-0.9.0-function-types.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/tests/cgreen/src/constraint.c b/tests/cgreen/src/constraint.c
-index 56c3625..d8972bb 100644
---- a/tests/cgreen/src/constraint.c
-+++ b/tests/cgreen/src/constraint.c
-@@ -22,7 +22,7 @@ static double unbox_double(intptr_t box);
- static double as_double(intptr_t box);
- 
- static int compare_using_matcher(Constraint *constraint, intptr_t actual);
--static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t actual, const char *test_file, int test_line, TestReporter *reporter);
-+static void test_with_matcher(Constraint *constraint, const char *function, intptr_t actual, const char *test_file, int test_line, TestReporter *reporter);
- 
- 
- void destroy_constraint(void *abstract) {
-@@ -168,15 +168,14 @@ static int compare_using_matcher(Constraint *constraint, intptr_t actual) {
-     return matches((void *)actual);
- }
- 
--static void test_with_matcher(Constraint *constraint, const char *function, const char* matcher_name, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
-+static void test_with_matcher(Constraint *constraint, const char *function, intptr_t matcher_function, const char *test_file, int test_line, TestReporter *reporter) {
-     (*reporter->assert_true)(
-             reporter,
-             test_file,
-             test_line,
-             (*constraint->compare)(constraint, matcher_function),
--            "Wanted parameter [%s] to match [%s] in function [%s]",
-+            "Wanted parameter [%s] to match [nil] in function [%s]",
-             constraint->parameter,
--            matcher_name,
-             function);
- }
- 
-
diff --git a/pkgs/by-name/li/libdbiDrivers/package.nix b/pkgs/by-name/li/libdbiDrivers/package.nix
deleted file mode 100644
index 2e4640e85f89..000000000000
--- a/pkgs/by-name/li/libdbiDrivers/package.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libdbi,
-  withMysql ? true,
-  libmysqlclient,
-  withSqlite ? true,
-  sqlite,
-  withLibpg ? true,
-  libpq,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libdbi-drivers";
-  version = "0.9.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libdbi-drivers/libdbi-drivers-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Q9LqzVc6T6/ylvqSXdl/vyrtvxrjXGJjR4IQxhAEyFQ=";
-  };
-
-  buildInputs = [
-    libdbi
-    sqlite
-  ]
-  ++ lib.optional withMysql libmysqlclient;
-
-  patches = [
-    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/24f48b86c8988ee3aaebc5f303d71e9d789f77b6
-    ./libdbi-drivers-0.9.0-buffer_overflow.patch
-    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/470b58e15dc6f406899b1695aec7fc98986b8f14
-    ./libdbi-drivers-0.9.0-470b58e15-wait-include.patch
-    # https://sourceforge.net/p/libdbi-drivers/libdbi-drivers/ci/9f3788269befd2e4290eef1df4b014bc2385d801
-    ./libdbi-drivers-0.9.0-9f378826-compare-type.patch
-    # fix function pointer type mismatches in tests
-    ./libdbi-drivers-0.9.0-function-types.patch
-  ];
-
-  postPatch = ''
-    sed -i '/SQLITE3_LIBS/ s/-lsqlite/-lsqlite3/' configure;
-  '';
-
-  configureFlags = [
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--disable-docs"
-    "--enable-libdbi"
-    "--with-dbi-incdir=${libdbi}/include"
-    "--with-dbi-libdir=${libdbi}/lib"
-  ]
-  ++ lib.optionals withMysql [
-    "--with-mysql"
-    "--with-mysql-incdir=${lib.getDev libmysqlclient}/include/mysql"
-    "--with-mysql-libdir=${libmysqlclient}/lib/mysql"
-  ]
-  ++ lib.optionals withSqlite [
-    "--with-sqlite3"
-    "--with-sqlite3-incdir=${sqlite.dev}/include/sqlite"
-    "--with-sqlite3-libdir=${sqlite.out}/lib/sqlite"
-  ]
-  ++ lib.optionals withLibpg [
-    "--with-pgsql"
-    "--with-pgsql-incdir=${libpq.dev}/include"
-    "--with-pgsql-libdir=${libpq}/lib/"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.cc.isClang [
-      "-Wno-error=incompatible-function-pointer-types"
-      "-Wno-error=int-conversion"
-    ]
-  );
-
-  installFlags = [ "DESTDIR=\${out}" ];
-
-  postInstall = ''
-    mv $out/$out/* $out
-    DIR=$out/$out
-    while rmdir $DIR 2>/dev/null; do
-      DIR="$(dirname "$DIR")"
-    done
-
-    # Remove the unneeded var/lib directories
-    rm -rf $out/var
-  '';
-
-  meta = {
-    homepage = "https://libdbi-drivers.sourceforge.net/";
-    description = "Database drivers for libdbi";
-    platforms = lib.platforms.all;
-    license = lib.licenses.lgpl21;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..9d468a32f12a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -970,6 +970,8 @@ mapAliases {
   libbpf_1 = throw "'libbpf_1' has been renamed to/replaced by 'libbpf'"; # Converted to throw 2025-10-27
   libbson = throw "'libbson' has been renamed to/replaced by 'mongoc'"; # Converted to throw 2025-10-27
   libcef = throw "'libcef' has been removed, as no packages depend on it"; # Added 2025-11-06
+  libdbiDrivers = warnAlias "'libdbiDrivers' has been renamed to 'libdbi-drivers'" libdbi-drivers; # Added 2026-02-08
+  libdbiDriversBase = warnAlias "'libdbiDriversBase' has been renamed to 'libdbi-drivers-base'" libdbi-drivers-base; # Added 2026-02-08
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d8df65291c2..dcca7fb1d8c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6839,7 +6839,7 @@ with pkgs;
 
   libchipcard = callPackage ../development/libraries/aqbanking/libchipcard.nix { };
 
-  libdbiDriversBase = libdbiDrivers.override {
+  libdbi-drivers-base = libdbi-drivers.override {
     withMysql = false;
     withSqlite = false;
   };
