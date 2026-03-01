From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php: simplify version definitions
Date: Sun, 01 Mar 2026 13:34:12 +0000
Message-ID: <495518.patch.2e8a74923e63@nixpkgs.nixlore.dev>
In-Reply-To: <495518@nixpkgs.nixlore.dev>
References: <495518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495518/commits/2e8a74923e63c6b486ee16dacf72684dedc5a099
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eac682cd51eb69c570886e1890a4a59b426badd0)
---
 pkgs/development/interpreters/php/8.2.nix     | 59 ---------------
 pkgs/development/interpreters/php/8.3.nix     | 59 ---------------
 pkgs/development/interpreters/php/8.4.nix     | 58 --------------
 pkgs/development/interpreters/php/8.5.nix     | 57 --------------
 pkgs/development/interpreters/php/default.nix | 75 ++++++++++++++++++-
 pkgs/development/interpreters/php/generic.nix |  2 +-
 6 files changed, 72 insertions(+), 238 deletions(-)
 delete mode 100644 pkgs/development/interpreters/php/8.2.nix
 delete mode 100644 pkgs/development/interpreters/php/8.3.nix
 delete mode 100644 pkgs/development/interpreters/php/8.4.nix
 delete mode 100644 pkgs/development/interpreters/php/8.5.nix

diff --git a/pkgs/development/interpreters/php/8.2.nix b/pkgs/development/interpreters/php/8.2.nix
deleted file mode 100644
index ecf54354a8b7..000000000000
--- a/pkgs/development/interpreters/php/8.2.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ callPackage, ... }@_args:
-
-let
-  base = callPackage ./generic.nix (
-    _args
-    // {
-      version = "8.2.30";
-      hash = "sha256-EEggtsj8lZ3eSzNCE19CvavyRuhpGKFjgaF9hEfIZvo=";
-    }
-  );
-in
-base.withExtensions (
-  { all, ... }:
-  with all;
-  [
-    bcmath
-    calendar
-    curl
-    ctype
-    dom
-    exif
-    fileinfo
-    filter
-    ftp
-    gd
-    gettext
-    gmp
-    iconv
-    imap
-    intl
-    ldap
-    mbstring
-    mysqli
-    mysqlnd
-    opcache
-    openssl
-    pcntl
-    pdo
-    pdo_mysql
-    pdo_odbc
-    pdo_pgsql
-    pdo_sqlite
-    pgsql
-    posix
-    readline
-    session
-    simplexml
-    sockets
-    soap
-    sodium
-    sysvsem
-    sqlite3
-    tokenizer
-    xmlreader
-    xmlwriter
-    zip
-    zlib
-  ]
-)
diff --git a/pkgs/development/interpreters/php/8.3.nix b/pkgs/development/interpreters/php/8.3.nix
deleted file mode 100644
index 5421559bc7f2..000000000000
--- a/pkgs/development/interpreters/php/8.3.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ callPackage, ... }@_args:
-
-let
-  base = callPackage ./generic.nix (
-    _args
-    // {
-      version = "8.3.30";
-      hash = "sha256-gAt7btULc8jueETuXy98xhL6p4daCqfEUp6O1YZqUDA=";
-    }
-  );
-in
-base.withExtensions (
-  { all, ... }:
-  with all;
-  [
-    bcmath
-    calendar
-    curl
-    ctype
-    dom
-    exif
-    fileinfo
-    filter
-    ftp
-    gd
-    gettext
-    gmp
-    iconv
-    imap
-    intl
-    ldap
-    mbstring
-    mysqli
-    mysqlnd
-    opcache
-    openssl
-    pcntl
-    pdo
-    pdo_mysql
-    pdo_odbc
-    pdo_pgsql
-    pdo_sqlite
-    pgsql
-    posix
-    readline
-    session
-    simplexml
-    sockets
-    soap
-    sodium
-    sysvsem
-    sqlite3
-    tokenizer
-    xmlreader
-    xmlwriter
-    zip
-    zlib
-  ]
-)
diff --git a/pkgs/development/interpreters/php/8.4.nix b/pkgs/development/interpreters/php/8.4.nix
deleted file mode 100644
index 3b1fcbd893c9..000000000000
--- a/pkgs/development/interpreters/php/8.4.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ callPackage, ... }@_args:
-
-let
-  base = callPackage ./generic.nix (
-    _args
-    // {
-      version = "8.4.18";
-      hash = "sha256-WGsy2Szrz7yklcX2rRozZAVT0KnAv9LmcVM02VnPmFg=";
-    }
-  );
-in
-base.withExtensions (
-  { all, ... }:
-  with all;
-  [
-    bcmath
-    calendar
-    curl
-    ctype
-    dom
-    exif
-    fileinfo
-    filter
-    ftp
-    gd
-    gettext
-    gmp
-    iconv
-    intl
-    ldap
-    mbstring
-    mysqli
-    mysqlnd
-    opcache
-    openssl
-    pcntl
-    pdo
-    pdo_mysql
-    pdo_odbc
-    pdo_pgsql
-    pdo_sqlite
-    pgsql
-    posix
-    readline
-    session
-    simplexml
-    sockets
-    soap
-    sodium
-    sysvsem
-    sqlite3
-    tokenizer
-    xmlreader
-    xmlwriter
-    zip
-    zlib
-  ]
-)
diff --git a/pkgs/development/interpreters/php/8.5.nix b/pkgs/development/interpreters/php/8.5.nix
deleted file mode 100644
index 6eecaf1b72cd..000000000000
--- a/pkgs/development/interpreters/php/8.5.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{ callPackage, ... }@_args:
-
-let
-  base = callPackage ./generic.nix (
-    _args
-    // {
-      version = "8.5.3";
-      hash = "sha256-/F7KvBg862TZ/KPc04e9KbK2dEgyavmY/eADEkkWgjs=";
-    }
-  );
-in
-base.withExtensions (
-  { all, ... }:
-  with all;
-  [
-    bcmath
-    calendar
-    curl
-    ctype
-    dom
-    exif
-    fileinfo
-    filter
-    ftp
-    gd
-    gettext
-    gmp
-    iconv
-    intl
-    ldap
-    mbstring
-    mysqli
-    mysqlnd
-    openssl
-    pcntl
-    pdo
-    pdo_mysql
-    pdo_odbc
-    pdo_pgsql
-    pdo_sqlite
-    pgsql
-    posix
-    readline
-    session
-    simplexml
-    sockets
-    soap
-    sodium
-    sysvsem
-    sqlite3
-    tokenizer
-    xmlreader
-    xmlwriter
-    zip
-    zlib
-  ]
-)
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index ba59bef5f802..ea895c44ac2b 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
   stdenv,
   llvmPackages,
@@ -12,10 +13,76 @@ let
       withJitSealloc = false; # See https://bugs.php.net/bug.php?id=78927 and https://bugs.php.net/bug.php?id=78630
     };
   };
+
+  generic =
+    { version, hash }:
+    let
+      base = callPackage ./generic.nix (commonArgs // { inherit version hash; });
+    in
+    base.withExtensions (
+      { all, ... }:
+      with all;
+      [
+        bcmath
+        calendar
+        curl
+        ctype
+        dom
+        exif
+        fileinfo
+        filter
+        ftp
+        gd
+        gettext
+        gmp
+        iconv
+        intl
+        ldap
+        mbstring
+        mysqli
+        mysqlnd
+        openssl
+        pcntl
+        pdo
+        pdo_mysql
+        pdo_odbc
+        pdo_pgsql
+        pdo_sqlite
+        pgsql
+        posix
+        readline
+        session
+        simplexml
+        sockets
+        soap
+        sodium
+        sysvsem
+        sqlite3
+        tokenizer
+        xmlreader
+        xmlwriter
+        zip
+        zlib
+      ]
+      ++ lib.optional (lib.versionOlder version "8.4") all.imap
+      ++ lib.optional (lib.versionOlder version "8.5") all.opcache
+    );
 in
 {
-  php82 = callPackage ./8.2.nix commonArgs;
-  php83 = callPackage ./8.3.nix commonArgs;
-  php84 = callPackage ./8.4.nix commonArgs;
-  php85 = callPackage ./8.5.nix commonArgs;
+  php82 = generic {
+    version = "8.2.30";
+    hash = "sha256-EEggtsj8lZ3eSzNCE19CvavyRuhpGKFjgaF9hEfIZvo=";
+  };
+  php83 = generic {
+    version = "8.3.30";
+    hash = "sha256-gAt7btULc8jueETuXy98xhL6p4daCqfEUp6O1YZqUDA=";
+  };
+  php84 = generic {
+    version = "8.4.18";
+    hash = "sha256-WGsy2Szrz7yklcX2rRozZAVT0KnAv9LmcVM02VnPmFg=";
+  };
+  php85 = generic {
+    version = "8.5.3";
+    hash = "sha256-/F7KvBg862TZ/KPc04e9KbK2dEgyavmY/eADEkkWgjs=";
+  };
 }
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 08cfabb16f12..ab4c13522983 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -389,7 +389,7 @@ let
               [
                 script
                 # Passed as an argument so that update.nix can ensure it does not become a store path.
-                (./. + "/${lib.versions.majorMinor version}.nix")
+                ./default.nix
               ];
             buildEnv = mkBuildEnv { } [ ];
             withExtensions = mkWithExtensions { } [ ];
