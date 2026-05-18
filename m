From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse2: nuke
Date: Mon, 18 May 2026 11:03:36 +0000
Message-ID: <521536.patch.e0ddba40f255@nixpkgs.nixlore.dev>
In-Reply-To: <521536@nixpkgs.nixlore.dev>
References: <521536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536/commits/e0ddba40f255b5e8960809b123812b589063efad
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   2 +-
 pkgs/os-specific/linux/fuse/common.nix        | 151 ------------------
 pkgs/os-specific/linux/fuse/default.nix       | 119 ++++++++++++--
 .../fuse2-Do-not-set-FUSERMOUNT_DIR.patch     |  11 --
 .../linux/fuse/fuse2-gettext-0.25.patch       |  13 --
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |  12 +-
 7 files changed, 108 insertions(+), 202 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/fuse/common.nix
 delete mode 100644 pkgs/os-specific/linux/fuse/fuse2-Do-not-set-FUSERMOUNT_DIR.patch
 delete mode 100644 pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 20aa808653cd..47b468ee5147 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `fuse2` has been dropped in favor of `fuse3`.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
 
diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
deleted file mode 100644
index 935661f5aa00..000000000000
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ /dev/null
@@ -1,151 +0,0 @@
-{ version, hash }:
-
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  fusePackages,
-  util-linux,
-  gettext,
-  shadow,
-  meson,
-  ninja,
-  pkg-config,
-  autoreconfHook,
-  runtimeShell,
-  udevCheckHook,
-}:
-
-let
-  isFuse3 = lib.hasPrefix "3" version;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fuse";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "libfuse";
-    repo = "libfuse";
-    tag = "fuse-${version}";
-    inherit hash;
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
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
-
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
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-    "man"
-  ]
-  ++ lib.optional isFuse3 "udev";
-
-  mesonFlags = lib.optionals isFuse3 [
-    "-Dudevrulesdir=/udev/rules.d"
-    "-Duseroot=false"
-    "-Dinitscriptdir="
-    "-Dexamples=false" # examples fail on musl and are just generally useless
-  ];
-
-  # Ensure that FUSE calls the setuid wrapper, not
-  # $out/bin/fusermount. It falls back to calling fusermount in
-  # $PATH, so it should also work on non-NixOS systems.
-  env.NIX_CFLAGS_COMPILE = ''-DFUSERMOUNT_DIR="/run/wrappers/bin"'';
-
-  preConfigure = ''
-    substituteInPlace lib/mount_util.c \
-      --replace-fail "/bin/mount" "${lib.getBin util-linux}/bin/mount" \
-      --replace-fail "/bin/umount" "${lib.getBin util-linux}/bin/umount"
-    substituteInPlace util/mount.fuse.c \
-      --replace-fail "/bin/sh" "${runtimeShell}"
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
-  '';
-
-  # v2: no tests, v3: all tests get skipped in a sandbox
-  doCheck = false;
-  doInstallCheck = true;
-
-  # Drop `/etc/fuse.conf` because it is a no-op config and
-  # would conflict with our fuse module.
-  postInstall = lib.optionalString isFuse3 ''
-    rm $out/etc/fuse.conf
-    mkdir $udev
-    mv $out/etc $udev
-  '';
-
-  # Don't pull in SUID `fusermount{,3}` binaries into development environment.
-  propagatedBuildOutputs = [ "out" ];
-
-  meta = {
-    description = "Library that allows filesystems to be implemented in user space";
-    longDescription = ''
-      FUSE (Filesystem in Userspace) is an interface for userspace programs to
-      export a filesystem to the Linux kernel. The FUSE project consists of two
-      components: The fuse kernel module (maintained in the regular kernel
-      repositories) and the libfuse userspace library (this package). libfuse
-      provides the reference implementation for communicating with the FUSE
-      kernel module.
-    '';
-    homepage = "https://github.com/libfuse/libfuse";
-    changelog = "https://github.com/libfuse/libfuse/releases/tag/fuse-${version}";
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      gpl2Only
-      lgpl21Only
-    ];
-    maintainers = with lib.maintainers; [
-      oxalica
-    ];
-    outputsToInstall = [ "bin" ];
-  };
-})
diff --git a/pkgs/os-specific/linux/fuse/default.nix b/pkgs/os-specific/linux/fuse/default.nix
index 983bb378d7c0..2d858863a848 100644
--- a/pkgs/os-specific/linux/fuse/default.nix
+++ b/pkgs/os-specific/linux/fuse/default.nix
@@ -1,20 +1,107 @@
-{ callPackage, util-linux }:
-
-let
-  mkFuse =
-    args:
-    callPackage (import ./common.nix args) {
-      inherit util-linux;
-    };
-in
 {
-  fuse_2 = mkFuse {
-    version = "2.9.9";
-    hash = "sha256-dgjM6M7xk5MHi9xPyCyvF0vq0KM8UCsEYBcMhkrdvfs=";
-  };
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  util-linux,
+  meson,
+  ninja,
+  pkg-config,
+  runtimeShell,
+  udevCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fus3";
+  version = "3.18.2";
 
-  fuse_3 = mkFuse {
-    version = "3.18.2";
+  src = fetchFromGitHub {
+    owner = "libfuse";
+    repo = "libfuse";
+    tag = "fuse-${finalAttrs.version}";
     hash = "sha256-QArQMSStVxwUo6CgU2JlXBdFWjzlGXfZk1AVGLGeE70=";
+
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  patches = [
+    ./fuse3-install.patch
+    ./fuse3-Do-not-set-FUSERMOUNT_DIR.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isMusl) [ udevCheckHook ] # inf rec on musl, so skip
+  ;
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "man"
+    "udev"
+  ];
+
+  mesonFlags = [
+    "-Dudevrulesdir=/udev/rules.d"
+    "-Duseroot=false"
+    "-Dinitscriptdir="
+    "-Dexamples=false" # examples fail on musl and are just generally useless
+  ];
+
+  # Ensure that FUSE calls the setuid wrapper, not
+  # $out/bin/fusermount. It falls back to calling fusermount in
+  # $PATH, so it should also work on non-NixOS systems.
+  env.NIX_CFLAGS_COMPILE = ''-DFUSERMOUNT_DIR="/run/wrappers/bin"'';
+
+  preConfigure = ''
+    substituteInPlace lib/mount_util.c \
+      --replace-fail "/bin/mount" "${lib.getBin util-linux}/bin/mount" \
+      --replace-fail "/bin/umount" "${lib.getBin util-linux}/bin/umount"
+    substituteInPlace util/mount.fuse.c \
+      --replace-fail "/bin/sh" "${runtimeShell}"
+  '';
+  # v2: no tests, v3: all tests get skipped in a sandbox
+  doCheck = false;
+  doInstallCheck = true;
+
+  # Drop `/etc/fuse.conf` because it is a no-op config and
+  # would conflict with our fuse module.
+  postInstall = ''
+    rm $out/etc/fuse.conf
+    mkdir $udev
+    mv $out/etc $udev
+  '';
+
+  # Don't pull in SUID `fusermount{,3}` binaries into development environment.
+  propagatedBuildOutputs = [ "out" ];
+
+  meta = {
+    description = "Library that allows filesystems to be implemented in user space";
+    longDescription = ''
+      FUSE (Filesystem in Userspace) is an interface for userspace programs to
+      export a filesystem to the Linux kernel. The FUSE project consists of two
+      components: The fuse kernel module (maintained in the regular kernel
+      repositories) and the libfuse userspace library (this package). libfuse
+      provides the reference implementation for communicating with the FUSE
+      kernel module.
+    '';
+    homepage = "https://github.com/libfuse/libfuse";
+    changelog = "https://github.com/libfuse/libfuse/releases/tag/fuse-${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    maintainers = with lib.maintainers; [
+      oxalica
+      jackr
+    ];
+    outputsToInstall = [ "bin" ];
   };
-}
+})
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
index 59f65f83ef84..f4a9b20dc055 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -825,6 +825,8 @@ mapAliases {
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
+  fuse = throw "'fuse', which pointed to 'fuse2' has been removed since it is deprecated in favor of fuse3"; # Added 2026-06-11
+  fuse2 = throw "'fuse2' has been removed since it is deprecated in favor of fuse3"; # Added 2026-05-18
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
   fuseiso = throw "'fuseiso' has been removed as it is unmaintained upstream, and depends on fuse2"; # Added 2026-05-05
   fusionInventory = warnAlias "'fusionInventory' has been renamed to 'fusioninventory-agent'" fusioninventory-agent; # Added 2026-02-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 514dc3f3df91..2b6bbf93d97f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8052,19 +8052,11 @@ with pkgs;
     inherit (linuxPackages) kernel;
   };
 
-  fusePackages = dontRecurseIntoAttrs (
-    callPackage ../os-specific/linux/fuse {
-      util-linux = util-linuxMinimal;
-    }
-  );
-  fuse = fuse2;
-  fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
-  fuse3 = lowPrio (
+  fuse3 =
     if stdenv.hostPlatform.isDarwin then
       macfuse-stubs.override { isFuse3 = true; }
     else
-      fusePackages.fuse_3
-  );
+      callPackage ../os-specific/linux/fuse { util-linux = util-linuxMinimal; };
 
   gpm-ncurses = gpm.override { withNcurses = true; };
 
