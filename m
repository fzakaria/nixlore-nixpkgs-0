From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urweb: migrate to by-name
Date: Thu, 23 Apr 2026 08:19:35 +0000
Message-ID: <512673.patch.7e7ecced6d8d@nixpkgs.nixlore.dev>
In-Reply-To: <512673@nixpkgs.nixlore.dev>
References: <512673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512673/commits/7e7ecced6d8d12c9f3c6b00beb6f878c278add33
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urweb/package.nix            | 83 ++++++++++++++++++++
 pkgs/development/compilers/urweb/default.nix | 83 --------------------
 pkgs/top-level/all-packages.nix              |  4 -
 3 files changed, 83 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/ur/urweb/package.nix
 delete mode 100644 pkgs/development/compilers/urweb/default.nix

diff --git a/pkgs/by-name/ur/urweb/package.nix b/pkgs/by-name/ur/urweb/package.nix
new file mode 100644
index 000000000000..9b7274bb326a
--- /dev/null
+++ b/pkgs/by-name/ur/urweb/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  file,
+  openssl,
+  mlton,
+  libmysqlclient,
+  libpq,
+  sqlite,
+  gcc,
+  icu,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "urweb";
+  version = "20200209";
+
+  src = fetchurl {
+    url = "https://github.com/urweb/urweb/releases/download/${version}/${pname}-${version}.tar.gz";
+    sha256 = "0qh6wcxfk5kf735i5gqwnkdirnnmqhnnpkfz96gz144dgz2i0c5c";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/urweb/urweb/commit/f7a38a95bee9d1aaf7ed83a651cfbce8da96ed44.patch";
+      sha256 = "TQFD9Y8OEOSFv6cqpHQ4WSNAPzl82MmVCAxLR4F4Uxc=";
+    })
+  ];
+
+  buildInputs = [
+    openssl
+    mlton
+    libmysqlclient
+    libpq
+    sqlite
+    icu
+  ];
+
+  prePatch = ''
+    sed -e 's@/usr/bin/file@${file}/bin/file@g' -i configure
+  '';
+
+  configureFlags = [ "--with-openssl=${openssl.dev}" ];
+
+  preConfigure = ''
+    export MSHEADER="${libmysqlclient}/include/mysql/mysql.h";
+    export SQHEADER="${sqlite.dev}/include/sqlite3.h";
+    export ICU_INCLUDES="-I${icu.dev}/include";
+
+    export CC="${gcc}/bin/gcc";
+    export CCARGS="-I$out/include \
+                   -L${lib.getLib openssl}/lib \
+                   -L${libmysqlclient}/lib \
+                   -L${libpq}/lib \
+                   -L${sqlite.out}/lib";
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # unresolved reference when linking liburweb.1.dylib
+    export LDFLAGS="-Wl,-undefined,dynamic_lookup";
+  '';
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    # Needed with GCC 12
+    "-Wno-error=use-after-free"
+  ];
+
+  # Be sure to keep the statically linked libraries
+  dontDisableStatic = true;
+
+  meta = {
+    description = "Advanced purely-functional web programming language";
+    mainProgram = "urweb";
+    homepage = "http://www.impredicative.com/ur/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [
+      lib.maintainers.thoughtpolice
+      lib.maintainers.sheganinans
+    ];
+  };
+}
diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
deleted file mode 100644
index 9b7274bb326a..000000000000
--- a/pkgs/development/compilers/urweb/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  file,
-  openssl,
-  mlton,
-  libmysqlclient,
-  libpq,
-  sqlite,
-  gcc,
-  icu,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "urweb";
-  version = "20200209";
-
-  src = fetchurl {
-    url = "https://github.com/urweb/urweb/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "0qh6wcxfk5kf735i5gqwnkdirnnmqhnnpkfz96gz144dgz2i0c5c";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/urweb/urweb/commit/f7a38a95bee9d1aaf7ed83a651cfbce8da96ed44.patch";
-      sha256 = "TQFD9Y8OEOSFv6cqpHQ4WSNAPzl82MmVCAxLR4F4Uxc=";
-    })
-  ];
-
-  buildInputs = [
-    openssl
-    mlton
-    libmysqlclient
-    libpq
-    sqlite
-    icu
-  ];
-
-  prePatch = ''
-    sed -e 's@/usr/bin/file@${file}/bin/file@g' -i configure
-  '';
-
-  configureFlags = [ "--with-openssl=${openssl.dev}" ];
-
-  preConfigure = ''
-    export MSHEADER="${libmysqlclient}/include/mysql/mysql.h";
-    export SQHEADER="${sqlite.dev}/include/sqlite3.h";
-    export ICU_INCLUDES="-I${icu.dev}/include";
-
-    export CC="${gcc}/bin/gcc";
-    export CCARGS="-I$out/include \
-                   -L${lib.getLib openssl}/lib \
-                   -L${libmysqlclient}/lib \
-                   -L${libpq}/lib \
-                   -L${sqlite.out}/lib";
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # unresolved reference when linking liburweb.1.dylib
-    export LDFLAGS="-Wl,-undefined,dynamic_lookup";
-  '';
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=use-after-free"
-  ];
-
-  # Be sure to keep the statically linked libraries
-  dontDisableStatic = true;
-
-  meta = {
-    description = "Advanced purely-functional web programming language";
-    mainProgram = "urweb";
-    homepage = "http://www.impredicative.com/ur/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [
-      lib.maintainers.thoughtpolice
-      lib.maintainers.sheganinans
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e6cc40f54d9..dc206f21d920 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4687,10 +4687,6 @@ with pkgs;
     stdenv = gcc14Stdenv;
   };
 
-  urweb = callPackage ../development/compilers/urweb {
-    icu = icu67;
-  };
-
   vcard = python3Packages.toPythonApplication python3Packages.vcard;
 
   inherit (callPackage ../development/compilers/vala { })
