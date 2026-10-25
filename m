From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fuse2: drop
Date: Sun, 25 Oct 2026 14:53:33 +0000
Message-ID: <578828.patch.7323444b4548@nixpkgs.nixlore.dev>
In-Reply-To: <578828@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828/commits/7323444b454812b5901ddeee8532551a4719cbf6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is considered end of life and was last maintainted in 2019.

We spent the 26.11 cycle working on removing our reliance on it and this
is the final stretch.
---
 pkgs/os-specific/linux/fuse/common.nix        | 68 ++++---------------
 pkgs/os-specific/linux/fuse/default.nix       | 15 ++--
 .../fuse2-Do-not-set-FUSERMOUNT_DIR.patch     | 11 ---
 .../linux/fuse/fuse2-gettext-0.25.patch       | 13 ----
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  3 +-
 6 files changed, 25 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/fuse/fuse2-Do-not-set-FUSERMOUNT_DIR.patch
 delete mode 100644 pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 935661f5aa00..a5009b916617 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -17,9 +17,6 @@
   udevCheckHook,
 }:
 
-let
-  isFuse3 = lib.hasPrefix "3" version;
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse";
   inherit version;
@@ -34,52 +31,27 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  patches =
-    lib.optional (!isFuse3 && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64))
-      (fetchpatch {
-        url = "https://github.com/libfuse/libfuse/commit/914871b20a901e3e1e981c92bc42b1c93b7ab81b.patch";
-        hash = "sha256-6hqu5npSUN8I7XLZRiCl+b60Sweb1n2ZZz5LroIzkvA=";
-      })
-    ++ (
-      if isFuse3 then
-        [
-          ./fuse3-install.patch
-          ./fuse3-Do-not-set-FUSERMOUNT_DIR.patch
-        ]
-      else
-        [
-          ./fuse2-Do-not-set-FUSERMOUNT_DIR.patch
-          (fetchpatch {
-            url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-fs/fuse/files/fuse-2.9.9-closefrom-glibc-2-34.patch?id=8a970396fca7aca2d5a761b8e7a8242f1eef14c9";
-            hash = "sha256-ELYBW/wxRcSMssv7ejCObrpsJHtOPJcGq33B9yHQII4=";
-          })
-          ./fuse2-gettext-0.25.patch
-        ]
-    );
+  patches = [
+    ./fuse3-install.patch
+    ./fuse3-Do-not-set-FUSERMOUNT_DIR.patch
+  ];
 
-  nativeBuildInputs =
-    if isFuse3 then
-      [
-        meson
-        ninja
-        pkg-config
-      ]
-      ++ lib.optionals (!stdenv.hostPlatform.isMusl) [ udevCheckHook ] # inf rec on musl, so skip
-    else
-      [
-        autoreconfHook
-        gettext
-      ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isMusl) [ udevCheckHook ]; # inf rec on musl, so skip
 
   outputs = [
     "bin"
     "out"
     "dev"
     "man"
-  ]
-  ++ lib.optional isFuse3 "udev";
+    "udev"
+  ];
 
-  mesonFlags = lib.optionals isFuse3 [
+  mesonFlags = [
     "-Dudevrulesdir=/udev/rules.d"
     "-Duseroot=false"
     "-Dinitscriptdir="
@@ -97,18 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/bin/umount" "${lib.getBin util-linux}/bin/umount"
     substituteInPlace util/mount.fuse.c \
       --replace-fail "/bin/sh" "${runtimeShell}"
-  ''
-  + lib.optionalString (!isFuse3) ''
-    export MOUNT_FUSE_PATH=$bin/bin
-
-    # Do not install these files for fuse2 which are not useful for NixOS.
-    export INIT_D_PATH=$TMPDIR/etc/init.d
-    export UDEV_RULES_PATH=$TMPDIR/etc/udev/rules.d
-
-    # This is for `setuid=`, and needs root permission anyway.
-    # No need to use the SUID wrapper.
-    substituteInPlace util/mount.fuse.c \
-      --replace-fail '"su"' '"${lib.getBin shadow.su}/bin/su"'
   '';
 
   # v2: no tests, v3: all tests get skipped in a sandbox
@@ -117,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Drop `/etc/fuse.conf` because it is a no-op config and
   # would conflict with our fuse module.
-  postInstall = lib.optionalString isFuse3 ''
+  postInstall = ''
     rm $out/etc/fuse.conf
     mkdir $udev
     mv $out/etc $udev
diff --git a/pkgs/os-specific/linux/fuse/default.nix b/pkgs/os-specific/linux/fuse/default.nix
index 983bb378d7c0..f068d94b4e9a 100644
--- a/pkgs/os-specific/linux/fuse/default.nix
+++ b/pkgs/os-specific/linux/fuse/default.nix
@@ -1,4 +1,9 @@
-{ callPackage, util-linux }:
+{
+  config,
+  lib,
+  callPackage,
+  util-linux,
+}:
 
 let
   mkFuse =
@@ -8,13 +13,11 @@ let
     };
 in
 {
-  fuse_2 = mkFuse {
-    version = "2.9.9";
-    hash = "sha256-dgjM6M7xk5MHi9xPyCyvF0vq0KM8UCsEYBcMhkrdvfs=";
-  };
-
   fuse_3 = mkFuse {
     version = "3.18.2";
     hash = "sha256-QArQMSStVxwUo6CgU2JlXBdFWjzlGXfZk1AVGLGeE70=";
   };
 }
+// lib.optionalAttrs config.allowAliases {
+  fuse_2 = throw "fuse2 has been removed because it is deemed end of life and unmaintained since 2019.";
+}
diff --git a/pkgs/os-specific/linux/fuse/fuse2-Do-not-set-FUSERMOUNT_DIR.patch b/pkgs/os-specific/linux/fuse/fuse2-Do-not-set-FUSERMOUNT_DIR.patch
deleted file mode 100644
index 8ff40f34f938..000000000000
--- a/pkgs/os-specific/linux/fuse/fuse2-Do-not-set-FUSERMOUNT_DIR.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/Makefile.am
-+++ b/lib/Makefile.am
-@@ -1,7 +1,7 @@
- ## Process this file with automake to produce Makefile.in
- 
- AUTOMAKE_OPTIONS = subdir-objects
--AM_CPPFLAGS = -I$(top_srcdir)/include -DFUSERMOUNT_DIR=\"$(bindir)\" \
-+AM_CPPFLAGS = -I$(top_srcdir)/include \
-  -D_FILE_OFFSET_BITS=64 -D_REENTRANT -DFUSE_USE_VERSION=26
- 
- lib_LTLIBRARIES = libfuse.la libulockmgr.la
diff --git a/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch b/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch
deleted file mode 100644
index 1f5cb7711eea..000000000000
--- a/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 9946a0e..4621771 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -4,6 +4,8 @@ AC_PREREQ(2.59d)
- AC_CONFIG_MACRO_DIR([m4])
- AC_CANONICAL_TARGET
- AM_INIT_AUTOMAKE([foreign])
-+AM_GNU_GETTEXT_VERSION([0.25])
-+AM_GNU_GETTEXT([external])
- m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES(yes)])
- AC_CONFIG_HEADERS(include/config.h)
- 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3942a6e15e54..26e4c6fc270b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -983,6 +983,7 @@ mapAliases {
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fscrypt-experimental = warnAlias "'fscrypt-experimental' has been renamed to/replaced by 'fscrypt'" fscrypt; # Added 2026-01-19
+  fuse2 = throw "'fuse2' has been removed because it has reached end of life."; # Added 2026-10-25
   fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
   fuse-ext2 = throw "'fuse-ext2' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-08-05
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c09e6a508e9..493613dc3056 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7415,8 +7415,7 @@ with pkgs;
       util-linux = util-linuxMinimal;
     }
   );
-  fuse = fuse2;
-  fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
+  fuse = fuse3;
   fuse3 = lowPrio (
     if stdenv.hostPlatform.isDarwin then
       macfuse-stubs.override { isFuse3 = true; }
