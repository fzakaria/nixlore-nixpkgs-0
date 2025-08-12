From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fuse-7z-ng: drop
Date: Tue, 12 Aug 2025 17:09:56 +0000
Message-ID: <433137.patch.a75b4809174e@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137/commits/a75b4809174e73318f8fc81f200bd72559ea6ee9
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed since we're dropping `p7zip`.
---
 doc/release-notes/rl-2511.section.md          |  2 +
 pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch   | 11 ----
 pkgs/by-name/fu/fuse-7z-ng/package.nix        | 64 -------------------
 .../zero-init-fuse-operations.patch           | 13 ----
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 3 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/no-pthread.patch
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/package.nix
 delete mode 100644 pkgs/by-name/fu/fuse-7z-ng/zero-init-fuse-operations.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 83f63cb254a6..67a59c94dd3e 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -42,6 +42,8 @@
 
 - `p7zip` has been modified to symlink to `_7zz` instead of it's original source from [p7zip-project/p7zip](https://github.com/p7zip-project/p7zip). This has been done since `p7zip` is no longer the only Linux (and Unix) implementation; `_7zz` is the official 7-zip release and sees more development. Additionally `p7zip` has been dropped by several other distributions.
 
+- `fuse-7z-ng` has been dropped as part of our removal of `p7zip` and because the upstream project hasn't received updates since 2018-07-20.
+
 - Greetd and its original greeters (`tuigreet`, `gtkgreet`, `qtgreet`, `regreet`, `wlgreet`) were moved from `greetd` namespace to top level (`greetd.tuigreet` -> `tuigreet`, `greetd.greetd` -> `greetd`, etc). The original attrs are available for compatibility as passthrus of `greetd`, but will emit a warning. They will be removed in future releases.
 
 - The `archipelago-minecraft` package was removed, as upstream no longer provides support for the Minecraft APWorld.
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
index 712207735b14..000000000000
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
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "FUSE-based filesystem that uses the p7zip library";
-    longDescription = ''
-      fuse-7z-ng is a FUSE file system that uses the p7zip
-      library to access all archive formats supported by 7-zip.
-
-      This project is a fork of fuse-7z ( https://gitorious.org/fuse-7z/fuse-7z ).
-    '';
-    platforms = platforms.linux;
-    license = licenses.gpl3Plus;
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
index e399b3a5f936..51272091d9de 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -733,6 +733,7 @@ mapAliases {
   frostwire = throw "frostwire was removed, as it was broken due to reproducibility issues, use `frostwire-bin` package instead."; # added 2024-05-17
   ftjam = throw "ftjam was removed, as it hasn't been updated since 2007 and fails to build"; # added 2025-01-02
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
+  fuse-7z-ng = throw "'fuse-7z-ng' has been dropped as unmaintained."; # added 2025-08-18
   fuse-common = throw "fuse-common was removed, because the udev rule was early included by systemd-udevd and the config is done by NixOS module `programs.fuse`"; # added 2024-09-29
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # added 2025-07-05
   futuresql = libsForQt5.futuresql; # added 2023-11-11
