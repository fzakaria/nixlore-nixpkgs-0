From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gpgme: move to pkgs/by-name
Date: Tue, 14 Oct 2025 08:17:02 +0000
Message-ID: <451898.patch.6fc82cbabec0@nixpkgs.nixlore.dev>
In-Reply-To: <451898@nixpkgs.nixlore.dev>
References: <451898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451898/commits/6fc82cbabec070129cedbc67b8f66f181c0d5dcf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpgme/LFS64.patch            |  34 ++++++
 pkgs/by-name/gp/gpgme/package.nix            | 117 +++++++++++++++++++
 pkgs/development/libraries/gpgme/LFS64.patch |  34 ------
 pkgs/development/libraries/gpgme/default.nix | 117 -------------------
 pkgs/top-level/all-packages.nix              |   2 -
 5 files changed, 151 insertions(+), 153 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpgme/LFS64.patch
 create mode 100644 pkgs/by-name/gp/gpgme/package.nix
 delete mode 100644 pkgs/development/libraries/gpgme/LFS64.patch
 delete mode 100644 pkgs/development/libraries/gpgme/default.nix

diff --git a/pkgs/by-name/gp/gpgme/LFS64.patch b/pkgs/by-name/gp/gpgme/LFS64.patch
new file mode 100644
index 000000000000..8aaed815d386
--- /dev/null
+++ b/pkgs/by-name/gp/gpgme/LFS64.patch
@@ -0,0 +1,34 @@
+From 1726e0a0a3b9765a4ddf99c506178d3939a46ccd Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Fri, 3 May 2024 13:39:26 +0200
+Subject: [PATCH] posix: don't use LFS64 types in struct linux_dirent64
+
+The *64_t types are transitional APIs for applications that do not yet
+fully support large files on 32-bit platforms.  They have been removed
+in musl 1.2.5, which caused gpgme to fail to build.  Since this is for
+a raw syscall anyway, it doesn't make sense to use libc-specific types
+here anyway, so I've changed this to match the definition of the
+struct used in the kernel (except there the kernel-specific u64 and
+s64 typedefs are used instead).
+---
+ src/posix-io.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/posix-io.c b/src/posix-io.c
+index a422d8f6..c943f75c 100644
+--- a/src/posix-io.c
++++ b/src/posix-io.c
+@@ -74,8 +74,8 @@
+  * define it ourselves.  */
+ struct linux_dirent64
+ {
+-  ino64_t d_ino;
+-  off64_t d_off;
++  uint64_t d_ino;
++  int64_t d_off;
+   unsigned short d_reclen;
+   unsigned char d_type;
+   char d_name[];
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
new file mode 100644
index 000000000000..649a636ae9f3
--- /dev/null
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  libgpg-error,
+  gnupg,
+  pkg-config,
+  glib,
+  pth,
+  libassuan,
+  which,
+  texinfo,
+  buildPackages,
+  # only for passthru.tests
+  gpa,
+  libsForQt5,
+  qt6Packages,
+  python3,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gpgme";
+  version = "2.0.1";
+
+  outputs = [
+    "out"
+    "dev"
+    "info"
+  ];
+
+  outputBin = "dev"; # gpgme-config; not so sure about gpgme-tool
+
+  src = fetchurl {
+    url = "mirror://gnupg/gpgme/gpgme-${version}.tar.bz2";
+    hash = "sha256-ghqwaVyELqtRdSqBmAySsEEMfq3QQQP3kdXSpSZ4SWY=";
+  };
+
+  patches = [
+    # Don't use deprecated LFS64 APIs (removed in musl 1.2.4)
+    # https://dev.gnupg.org/D600
+    ./LFS64.patch
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gnupg
+    pkg-config
+    texinfo
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    libassuan
+    libgpg-error
+    pth
+  ];
+
+  nativeCheckInputs = [ which ];
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  dontWrapQtApps = true;
+
+  configureFlags = [
+    "--enable-fixed-path=${gnupg}/bin"
+    "--with-libgpg-error-prefix=${libgpg-error.dev}"
+    "--with-libassuan-prefix=${libassuan.dev}"
+  ]
+  # Tests will try to communicate with gpg-agent instance via a UNIX socket
+  # which has a path length limit. Nix on darwin is using a build directory
+  # that already has quite a long path and the resulting socket path doesn't
+  # fit in the limit. https://github.com/NixOS/nix/pull/1085
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    # https://www.gnupg.org/documentation/manuals/gpgme/Largefile-Support-_0028LFS_0029.html
+    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
+  );
+
+  enableParallelBuilding = true;
+
+  # prevent tests from being run during the buildPhase
+  makeFlags = [ "tests=" ];
+
+  doCheck = true;
+
+  checkFlags = [
+    "-C"
+    "tests"
+  ];
+
+  passthru.tests = {
+    inherit gpa;
+    python = python3.pkgs.gpgme;
+    qt5 = libsForQt5.qgpgme;
+    qt6 = qt6Packages.qgpgme;
+  };
+
+  meta = with lib; {
+    homepage = "https://gnupg.org/software/gpgme/index.html";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgme.git;f=NEWS;hb=gpgme-${version}";
+    description = "Library for making GnuPG easier to use";
+    longDescription = ''
+      GnuPG Made Easy (GPGME) is a library designed to make access to GnuPG
+      easier for applications. It provides a High-Level Crypto API for
+      encryption, decryption, signing, signature verification and key
+      management.
+    '';
+    license = with licenses; [
+      lgpl21Plus
+      gpl3Plus
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/development/libraries/gpgme/LFS64.patch b/pkgs/development/libraries/gpgme/LFS64.patch
deleted file mode 100644
index 8aaed815d386..000000000000
--- a/pkgs/development/libraries/gpgme/LFS64.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 1726e0a0a3b9765a4ddf99c506178d3939a46ccd Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Fri, 3 May 2024 13:39:26 +0200
-Subject: [PATCH] posix: don't use LFS64 types in struct linux_dirent64
-
-The *64_t types are transitional APIs for applications that do not yet
-fully support large files on 32-bit platforms.  They have been removed
-in musl 1.2.5, which caused gpgme to fail to build.  Since this is for
-a raw syscall anyway, it doesn't make sense to use libc-specific types
-here anyway, so I've changed this to match the definition of the
-struct used in the kernel (except there the kernel-specific u64 and
-s64 typedefs are used instead).
----
- src/posix-io.c | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/posix-io.c b/src/posix-io.c
-index a422d8f6..c943f75c 100644
---- a/src/posix-io.c
-+++ b/src/posix-io.c
-@@ -74,8 +74,8 @@
-  * define it ourselves.  */
- struct linux_dirent64
- {
--  ino64_t d_ino;
--  off64_t d_off;
-+  uint64_t d_ino;
-+  int64_t d_off;
-   unsigned short d_reclen;
-   unsigned char d_type;
-   char d_name[];
--- 
-2.44.0
-
diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
deleted file mode 100644
index 649a636ae9f3..000000000000
--- a/pkgs/development/libraries/gpgme/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  libgpg-error,
-  gnupg,
-  pkg-config,
-  glib,
-  pth,
-  libassuan,
-  which,
-  texinfo,
-  buildPackages,
-  # only for passthru.tests
-  gpa,
-  libsForQt5,
-  qt6Packages,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gpgme";
-  version = "2.0.1";
-
-  outputs = [
-    "out"
-    "dev"
-    "info"
-  ];
-
-  outputBin = "dev"; # gpgme-config; not so sure about gpgme-tool
-
-  src = fetchurl {
-    url = "mirror://gnupg/gpgme/gpgme-${version}.tar.bz2";
-    hash = "sha256-ghqwaVyELqtRdSqBmAySsEEMfq3QQQP3kdXSpSZ4SWY=";
-  };
-
-  patches = [
-    # Don't use deprecated LFS64 APIs (removed in musl 1.2.4)
-    # https://dev.gnupg.org/D600
-    ./LFS64.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gnupg
-    pkg-config
-    texinfo
-  ];
-
-  propagatedBuildInputs = [
-    glib
-    libassuan
-    libgpg-error
-    pth
-  ];
-
-  nativeCheckInputs = [ which ];
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  dontWrapQtApps = true;
-
-  configureFlags = [
-    "--enable-fixed-path=${gnupg}/bin"
-    "--with-libgpg-error-prefix=${libgpg-error.dev}"
-    "--with-libassuan-prefix=${libassuan.dev}"
-  ]
-  # Tests will try to communicate with gpg-agent instance via a UNIX socket
-  # which has a path length limit. Nix on darwin is using a build directory
-  # that already has quite a long path and the resulting socket path doesn't
-  # fit in the limit. https://github.com/NixOS/nix/pull/1085
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-gpg-test" ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    # https://www.gnupg.org/documentation/manuals/gpgme/Largefile-Support-_0028LFS_0029.html
-    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
-  );
-
-  enableParallelBuilding = true;
-
-  # prevent tests from being run during the buildPhase
-  makeFlags = [ "tests=" ];
-
-  doCheck = true;
-
-  checkFlags = [
-    "-C"
-    "tests"
-  ];
-
-  passthru.tests = {
-    inherit gpa;
-    python = python3.pkgs.gpgme;
-    qt5 = libsForQt5.qgpgme;
-    qt6 = qt6Packages.qgpgme;
-  };
-
-  meta = with lib; {
-    homepage = "https://gnupg.org/software/gpgme/index.html";
-    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgme.git;f=NEWS;hb=gpgme-${version}";
-    description = "Library for making GnuPG easier to use";
-    longDescription = ''
-      GnuPG Made Easy (GPGME) is a library designed to make access to GnuPG
-      easier for applications. It provides a High-Level Crypto API for
-      encryption, decryption, signing, signature verification and key
-      management.
-    '';
-    license = with licenses; [
-      lgpl21Plus
-      gpl3Plus
-    ];
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecbf644f5d5d..cb741746e1e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7504,8 +7504,6 @@ with pkgs;
     autoconf = buildPackages.autoconf269;
   };
 
-  gpgme = callPackage ../development/libraries/gpgme { };
-
   grantlee = libsForQt5.callPackage ../development/libraries/grantlee { };
 
   glib = callPackage ../by-name/gl/glib/package.nix (
