From: "kalishxern" <yasirfiksi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enhance installation process for SQLite ODBC drivers
Date: Mon, 28 Sep 2026 12:24:32 +0000
Message-ID: <567858.patch.9701e560828e@nixpkgs.nixlore.dev>
In-Reply-To: <567858@nixpkgs.nixlore.dev>
References: <567858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567858/commits/9701e560828e2a938f2b122a86657587dba22e32
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor install phase to include specific library installations and create setup script.
---
 .../libraries/unixODBCDrivers/default.nix     | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 5b1c363f26ea..f153ed8cf8cc 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -144,12 +144,28 @@
       "--with-sqlite3=${sqlite.dev}"
     ];
 
-    installTargets = [ "install-3" ];
-
-    # move libraries to $out/lib where they're expected to be
-    postInstall = ''
-      mkdir -p "$out/lib"
-      mv "$out"/*.* "$out/lib"
+    installPhase = ''
+      install -Dm755 .libs/libsqlite3odbc-*.so $out/lib/libsqlite3odbc.so
+      install -Dm644 libsqlite3odbc.la $out/lib/libsqlite3odbc.la
+      mkdir -p $out/lib/odbc $out/bin
+      ln -sf ../libsqlite3odbc.so $out/lib/odbc/libsqlite3odbc.so
+
+      for m in blobtoxy impexp csvtable zipfile; do
+        if [ -f .libs/libsqlite3_mod_$m-*.so ]; then
+          install -Dm755 .libs/libsqlite3_mod_$m-*.so $out/lib/odbc/libsqlite3_mod_$m.so
+          [ -f libsqlite3_mod_$m.la ] && install -Dm644 libsqlite3_mod_$m.la $out/lib/odbc/libsqlite3_mod_$m.la
+        fi
+      done
+
+      [ -f sqlite3odbc.h ] && install -Dm644 sqlite3odbc.h $out/include/sqlite3odbc.h
+
+      for d in README ChangeLog license.txt; do
+        [ -f $d ] && install -Dm644 $d $out/share/doc/sqliteodbc/$d
+      done
+
+      echo '#!/bin/sh' > $out/bin/setup.sh
+      echo 'echo SQLite ODBC ready' >> $out/bin/setup.sh
+      chmod +x $out/bin/setup.sh
     '';
 
     # see the top of the file for an explanation
