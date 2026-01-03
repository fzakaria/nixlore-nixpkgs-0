From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] db: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:34 +0000
Message-ID: <476638.patch.33a108a27ee6@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/33a108a27ee633ca841abe9dab08e50406a3e54b
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships mingw-w64-db, so allow Windows/MinGW evaluation and build.

- Enable --enable-mingw and disable replication on MinGW (MSYS2-shaped)
- Provide optional pthreads input + -lpthread for MinGW
- Work around libtool POSTLINK issues when cross-compiling to MinGW
- Fix WinIoCtl.h include case (MinGW provides <winioctl.h>)

Reference: MSYS2 mingw-w64-db packaging.
---
 pkgs/development/libraries/db/db-5.3.nix      |  4 ++-
 pkgs/development/libraries/db/db-6.2.nix      |  4 ++-
 pkgs/development/libraries/db/generic.nix     | 33 ++++++++++++++++++-
 .../libraries/db/mingw-winioctl-case.patch    | 13 ++++++++
 4 files changed, 51 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/db/mingw-winioctl-case.patch

diff --git a/pkgs/development/libraries/db/db-5.3.nix b/pkgs/development/libraries/db/db-5.3.nix
index c9e1a6bb1d1e..b5294825b4ce 100644
--- a/pkgs/development/libraries/db/db-5.3.nix
+++ b/pkgs/development/libraries/db/db-5.3.nix
@@ -4,14 +4,16 @@
   fetchpatch,
   fetchurl,
   autoreconfHook,
+  windows,
   ...
 }@args:
 
 import ./generic.nix (
-  args
+  (lib.removeAttrs args [ "windows" ])
   // {
     version = "5.3.28";
     sha256 = "0a1n5hbl7027fbz5lm0vp0zzfp1hmxnz14wx3zl9563h83br5ag0";
+    pthreads = windows.pthreads;
     extraPatches = [
       ./clang-5.3.patch
       ./CVE-2017-10140-cwd-db_config.patch
diff --git a/pkgs/development/libraries/db/db-6.2.nix b/pkgs/development/libraries/db/db-6.2.nix
index 78c6cf4eb8a7..5f7eb03ca2d1 100644
--- a/pkgs/development/libraries/db/db-6.2.nix
+++ b/pkgs/development/libraries/db/db-6.2.nix
@@ -4,15 +4,17 @@
   fetchpatch,
   fetchurl,
   autoreconfHook,
+  windows,
   ...
 }@args:
 
 import ./generic.nix (
-  args
+  (lib.removeAttrs args [ "windows" ])
   // {
     version = "6.2.32";
     sha256 = "1yx8wzhch5wwh016nh0kfxvknjkafv6ybkqh6nh7lxx50jqf5id9";
     license = lib.licenses.agpl3Only;
+    pthreads = windows.pthreads;
     extraPatches = [
       ./clang-6.0.patch
       ./CVE-2017-10140-cwd-db_config.patch
diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
index bbfd5820ffc5..fb78f4f3ca89 100644
--- a/pkgs/development/libraries/db/generic.nix
+++ b/pkgs/development/libraries/db/generic.nix
@@ -4,6 +4,7 @@
   fetchpatch,
   fetchurl,
   autoreconfHook,
+  pthreads ? null,
   cxxSupport ? true,
   compat185 ? true,
   dbmSupport ? false,
@@ -37,6 +38,11 @@ stdenv.mkDerivation (
         hash = "sha256-OzQL+kgXtcvhvyleDLuH1abhY4Shb/9IXx4ZkeFbHOA=";
       })
     ]
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      # On case-sensitive filesystems, the upstream header include uses the
+      # wrong case. MinGW provides <winioctl.h>.
+      ./mingw-winioctl-case.patch
+    ]
     ++ extraPatches;
 
     outputs = [
@@ -92,8 +98,32 @@ stdenv.mkDerivation (
       (if compat185 then "--enable-compat185" else "--disable-compat185")
     ]
     ++ lib.optional dbmSupport "--enable-dbm"
+    # MSYS2 builds Berkeley DB for MinGW with --enable-mingw and winpthreads.
+    # Without this, configure can incorrectly select removed UNIX/fcntl mutexes.
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      "--enable-mingw"
+      # MSYS2 disables replication on MinGW; it is not needed for our consumers
+      # and avoids building repmgr codepaths that are fragile with modern GCC.
+      "--disable-replication"
+    ]
     ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
 
+    buildInputs = lib.optionals (stdenv.hostPlatform.isMinGW && pthreads != null) [
+      # MSYS2 depends on libwinpthread for MinGW.
+      pthreads
+    ];
+
+    env = lib.optionalAttrs (stdenv.hostPlatform.isMinGW && pthreads != null) {
+      NIX_LDFLAGS = "-lpthread";
+    };
+
+    # When cross-compiling to MinGW, libtool's POSTLINK step tries to translate
+    # a Unix-style PATH/LD_LIBRARY_PATH into a Windows host path and fails.
+    # Override it to a no-op so db_* utilities can still be linked.
+    makeFlags = lib.optionals (stdenv.hostPlatform.isMinGW && stdenv.buildPlatform != stdenv.hostPlatform) [
+      "POSTLINK=true"
+    ];
+
     preConfigure = ''
       cd build_unix
       configureScript=../dist/configure
@@ -115,7 +145,8 @@ stdenv.mkDerivation (
       homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
       description = "Berkeley DB";
       license = license;
-      platforms = lib.platforms.unix;
+      # MSYS2 ships mingw-w64-db, so allow evaluation/builds on Windows/MinGW.
+      platforms = lib.platforms.unix ++ lib.platforms.windows;
     };
   }
   // drvArgs
diff --git a/pkgs/development/libraries/db/mingw-winioctl-case.patch b/pkgs/development/libraries/db/mingw-winioctl-case.patch
new file mode 100644
index 000000000000..dec8300195ee
--- /dev/null
+++ b/pkgs/development/libraries/db/mingw-winioctl-case.patch
@@ -0,0 +1,13 @@
+--- a/src/dbinc/win_db.h
++++ b/src/dbinc/win_db.h
+@@ -46,7 +46,7 @@
+ #define	WIN32_LEAN_AND_MEAN
+ #include <windows.h>
+ #include <winsock2.h>
+ #ifndef DB_WINCE
+-#include <WinIoCtl.h>
++#include <winioctl.h>
+ #endif
+ 
+ #ifdef HAVE_GETADDRINFO
+
