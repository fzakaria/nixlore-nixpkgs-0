From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-7z-ng: drop
Date: Fri, 05 Jun 2026 14:46:45 +0000
Message-ID: <528453.patch.fc5977952601@nixpkgs.nixlore.dev>
In-Reply-To: <528453@nixpkgs.nixlore.dev>
References: <528453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528453/commits/fc5977952601397cfb8cd7e6ba013756908c7e69
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch   | 11 ----
 pkgs/by-name/fu/fuse-7z-ng/package.nix        | 64 -------------------
 .../zero-init-fuse-operations.patch           | 13 ----
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/package.nix
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/zero-init-fuse-operations.patch

diff --git a/pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch b/pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch
deleted file mode 100644
index 193090defebc..000000000000
--- a/pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-pthread_yield() is not used by fuse-7z-ng, fails configure.
---- a/configure.ac
-+++ b/configure.ac
-@@ -25,7 +25,6 @@ AC_CHECK_HEADERS([fcntl.h stddef.h string.h unistd.h dlfcn.h dirent.h])
- AC_CHECK_FUNCS([memset memmove])
- AC_CHECK_FUNCS([sqrt])
- 
--AC_CHECK_LIB([pthread], [pthread_yield],,AC_MSG_ERROR([pthread library not found.]))
- AC_CHECK_LIB([dl], [dlclose])
- 
- PKG_CHECK_MODULES([fuse], [fuse >= 2.8])
diff --git a/pkgs/by-name/fu/fuse-7z-ng/package.nix b/pkgs/by-name/fu/fuse-7z-ng/package.nix
deleted file mode 100644
index d9fe4b907284..000000000000
--- a/pkgs/by-name/fu/fuse-7z-ng/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fuse,
-  p7zip,
-  autoconf,
-  automake,
-  pkg-config,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fuse-7z-ng";
-  version = "0-unstable-2014-06-08";
-
-  src = fetchFromGitHub {
-    owner = "kedazo";
-    repo = "fuse-7z-ng";
-    rev = "eb5efb1f304c2b7bc2e0389ba06c9bf2ac4b932c";
-    sha256 = "17v1gcmg5q661b047zxjar735i4d3508dimw1x3z1pk4d1zjhp3x";
-  };
-  patches = [
-    # Drop unused pthread library. pthread_yield()
-    # fails the configure.
-    ./no-pthread.patch
-    # Zero-initialize unset fields of `struct fuse_operations` so that
-    # garbage values don't cause segfault.
-    # <https://github.com/kedazo/fuse-7z-ng/pull/8>
-    ./zero-init-fuse-operations.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-    autoconf
-    automake
-  ];
-  buildInputs = [ fuse ];
-
-  preConfigure = "./autogen.sh";
-
-  libs = lib.makeLibraryPath [ p7zip ]; # 'cause 7z.so is loaded manually
-  postInstall = ''
-    wrapProgram $out/bin/fuse-7z-ng --suffix LD_LIBRARY_PATH : "${libs}/p7zip"
-
-    mkdir -p $out/share/doc/fuse-7z-ng
-    cp TODO README NEWS COPYING ChangeLog AUTHORS $out/share/doc/fuse-7z-ng/
-  '';
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "FUSE-based filesystem that uses the p7zip library";
-    longDescription = ''
-      fuse-7z-ng is a FUSE file system that uses the p7zip
-      library to access all archive formats supported by 7-zip.
-
-      This project is a fork of fuse-7z ( https://gitorious.org/fuse-7z/fuse-7z ).
-    '';
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "fuse-7z-ng";
-  };
-}
diff --git a/pkgs/by-name/fu/fuse-7z-ng/zero-init-fuse-operations.patch b/pkgs/by-name/fu/fuse-7z-ng/zero-init-fuse-operations.patch
deleted file mode 100644
index 35acdaa04542..000000000000
--- a/pkgs/by-name/fu/fuse-7z-ng/zero-init-fuse-operations.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Zero-initialize unset fields of `struct fuse_operations`.
-<https://github.com/kedazo/fuse-7z-ng/pull/8>
---- a/src/main.cpp
-+++ b/src/main.cpp
-@@ -195,7 +195,7 @@ main (int argc, char **argv)
-         mkdir(param.mountpoint, 0750);
-     }
- 
--    struct fuse_operations fuse7z_oper;
-+    struct fuse_operations fuse7z_oper = {0};
-     fuse7z_oper.init = fuse7z_init;
-     fuse7z_oper.destroy = fuse7z_destroy;
-     fuse7z_oper.readdir = fuse7z_readdir;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 461179a42573..e10392e6eb49 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -814,6 +814,7 @@ mapAliases {
   freerdpUnstable = throw "'freerdpUnstable' has been renamed to/replaced by 'freerdp'"; # Converted to throw 2025-10-27
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
+  fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
   fusionInventory = warnAlias "'fusionInventory' has been renamed to 'fusioninventory-agent'" fusioninventory-agent; # Added 2026-02-08
   futuresql = throw "'futuresql' has been renamed to/replaced by 'libsForQt5.futuresql'"; # Converted to throw 2025-10-27
