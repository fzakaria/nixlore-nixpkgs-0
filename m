From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lirc: 0.10.2 -> 0.10.2-unstable-2026-06-07
Date: Wed, 27 May 2026 13:26:28 +0000
Message-ID: <524844.patch.298b384d2314@nixpkgs.nixlore.dev>
In-Reply-To: <524844@nixpkgs.nixlore.dev>
References: <524844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524844/commits/298b384d2314269a43062c947ba43d22e72b47f6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes cross compilation and makes many patches redundant.
---
 pkgs/by-name/li/lirc/linux-headers-5.18.patch | 35 -------
 pkgs/by-name/li/lirc/package.nix              | 99 +++++++++++--------
 pkgs/by-name/li/lirc/pythonpath.patch         | 13 ---
 pkgs/by-name/li/lirc/ubuntu.diff              | 22 -----
 4 files changed, 57 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/by-name/li/lirc/linux-headers-5.18.patch
 delete mode 100644 pkgs/by-name/li/lirc/pythonpath.patch
 delete mode 100644 pkgs/by-name/li/lirc/ubuntu.diff

diff --git a/pkgs/by-name/li/lirc/linux-headers-5.18.patch b/pkgs/by-name/li/lirc/linux-headers-5.18.patch
deleted file mode 100644
index 733c423b7a83..000000000000
--- a/pkgs/by-name/li/lirc/linux-headers-5.18.patch
+++ /dev/null
@@ -1,35 +0,0 @@
---- a/daemons/lircd.cpp
-+++ b/daemons/lircd.cpp
-@@ -110,6 +110,17 @@ int clock_gettime(int clk_id, struct timespec *t){
- #endif
- #define WHITE_SPACE " \t"
- 
-+/* Defines removed in linux-headers-5.18:
-+     https://sourceforge.net/p/lirc/git/merge-requests/45/
-+ */
-+#ifndef LIRC_CAN_SET_REC_FILTER
-+#    define LIRC_CAN_SET_REC_FILTER 0x08000000
-+#endif
-+
-+#ifndef LIRC_CAN_NOTIFY_DECODE
-+#    define LIRC_CAN_NOTIFY_DECODE 0x01000000
-+#endif
-+
- static const logchannel_t logchannel = LOG_APP;
- 
- /** How long we sleep while waiting for busy write sockets. */
---- a/tools/lirc-lsplugins.cpp
-+++ b/tools/lirc-lsplugins.cpp
-@@ -21,6 +21,12 @@
- #include "config.h"
- #include "lirc_private.h"
- 
-+/* Defines removed in linux-headers-5.18:
-+     https://sourceforge.net/p/lirc/git/merge-requests/45/
-+ */
-+#ifndef LIRC_CAN_NOTIFY_DECODE
-+#    define LIRC_CAN_NOTIFY_DECODE 0x01000000
-+#endif
- 
- #define USAGE \
- 	"\nSynopsis:\n" \
diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index b05832c3b77c..1b9ed581f56b 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -1,8 +1,9 @@
 {
   lib,
   stdenv,
+  fetchgit,
   fetchurl,
-  fetchpatch,
+  buildPackages,
   autoreconfHook,
   pkg-config,
   help2man,
@@ -17,72 +18,50 @@
   libice,
   libsm,
   libx11,
+  runtimeShellPackage,
 }:
 
 let
-  pythonEnv = python3.pythonOnBuildForHost.withPackages (
+  pythonBuildEnv = python3.pythonOnBuildForHost.withPackages (
     p: with p; [
-      pyyaml
       setuptools
     ]
   );
+  pythonHostEnv = python3.withPackages (
+    p: with p; [
+      pyyaml
+    ]
+  );
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lirc";
-  version = "0.10.2";
+  version = "0.10.2-unstable-2026-06-07";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/lirc/lirc-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-PUTsgnSIHPJi8WCAVkHwgn/8wgreDYXn5vO5Dg09Iio=";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/lirc/git";
+    rev = "b0f06cbf027fa767d5456311d9195803167290f5";
+    hash = "sha256-i4acp2htuaR0mTOI8oZ6NWf0NUESxJZVI5Z+cRX9Cfw=";
   };
 
-  patches = [
-    # Fix installation of Python bindings
-    (fetchpatch {
-      url = "https://sourceforge.net/p/lirc/tickets/339/attachment/0001-Fix-Python-bindings.patch";
-      sha256 = "088a39x8c1qd81qwvbiqd6crb2lk777wmrs8rdh1ga06lglyvbly";
-    })
-
-    # Add a workaround for linux-headers-5.18 until upstream adapts:
-    #   https://sourceforge.net/p/lirc/git/merge-requests/45/
-    ./linux-headers-5.18.patch
-
-    # remove check for `Ubuntu` in /proc/version which will override
-    # --with-systemdsystemunitdir
-    # https://sourceforge.net/p/lirc/tickets/385/
-    ./ubuntu.diff
-
-    # fix overriding PYTHONPATH
-    ./pythonpath.patch
-  ];
-
   postPatch = ''
-    patchShebangs .
-
-    # Pull fix for new pyyaml pending upstream inclusion
-    #   https://sourceforge.net/p/lirc/git/merge-requests/39/
-    substituteInPlace python-pkg/lirc/database.py \
-      --replace-fail 'yaml.load(' 'yaml.safe_load('
-
+    patchShebangs tools/lirc-make-devinput tools/irdb-get doc/
     substituteInPlace systemd/*.service \
       --replace-fail "ExecStart=/usr/" "ExecStart=''${!outputBin}/"
   '';
 
-  preConfigure = ''
-    export PKGCONFIG="$PKG_CONFIG"
-  '';
-
   strictDeps = true;
 
   nativeBuildInputs = [
     autoreconfHook
     help2man
     libxslt
-    pythonEnv
+    pythonBuildEnv
     pkg-config
   ];
 
   buildInputs = [
+    runtimeShellPackage
+    pythonHostEnv
     alsa-lib
     systemd
     libusb-compat-0_1
@@ -93,6 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env.DEVINPUT_HEADER = "${linuxHeaders}/include/linux/input-event-codes.h";
+  env.LIRC_REMOTES_LIST =
+    "file://"
+    + (fetchurl {
+      name = "lirc-remotes.list";
+      url = "http://lirc-remotes.sourceforge.net/remotes.list";
+      hash = "sha256-TVkV19ApWiupiHEyBldaiDuJDc9k0uZzP5UKuuYplfU=";
+    });
 
   configureFlags = [
     "--sysconfdir=/etc"
@@ -101,7 +87,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-uinput" # explicit activation because build env has no uinput
     "--enable-devinput" # explicit activation because build env has no /dev/input
     "--with-lockdir=/run/lirc/lock" # /run/lock is not writable for 'lirc' user
-    "PYTHON=${pythonEnv.interpreter}"
+    # So $out/bin/irexec will use the host platform's runtimeShell
+    "SH_PATH=${lib.getExe runtimeShellPackage}"
   ];
 
   installFlags = [
@@ -127,11 +114,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     moveToOutput "${python3.sitePackages}" "$out"
-    # $out/bin/lirc-setup is symlinked to $lib/''${python3.sitePackages}, so it
-    # has to be fixed due to the above.
+  ''
+  # $out/bin/lirc-setup is symlinked to $lib/''${python3.sitePackages}, so it
+  # has to be fixed due to the above.
+  + ''
     rm $out/bin/lirc-setup
     ln -s $out/${python3.sitePackages}/lirc-setup/lirc-setup $out/bin/lirc-setup
+  ''
+  # Fix the shebangs of scripts used during build and also distributed for
+  # the host to use.
+  + ''
+    patchShebangs --host --update \
+      ''${!outputBin}/bin/{lirc-make-devinput,irdb-get}
+  ''
+  # This script is used during build, and its shebang is patched during
+  # postPatch above. Upstream's doc/Makefile.am lists it as a _DATA file so it
+  # doesn't get the executable bit when installed. We don't make it an
+  # executable so `patchShebangs --host --update` will patch it too, as it is
+  # meant for imperative installations, where external drivers and their docs
+  # might be added by another package and the package manager regenerates the
+  # table of contents. This is not relevant for Nix because packages' outputs
+  # cannot be altered by other packages.
+  + ''
+    rm ''${!outputDoc}/share/doc/lirc/plugindocs/make-ext-driver-toc.sh
   '';
+  # Avoid retaining references to buildPlatform's interpreters that are used
+  # during build, but should not be part of $out. See fixes above in
+  # `postFixup`.
+  disallowedReferences =
+    lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)
+      [
+        buildPackages.runtimeShellPackage
+        buildPackages.python3
+      ];
 
   # Upstream ships broken symlinks in docs
   dontCheckForBrokenSymlinks = true;
diff --git a/pkgs/by-name/li/lirc/pythonpath.patch b/pkgs/by-name/li/lirc/pythonpath.patch
deleted file mode 100644
index 53605962ecaa..000000000000
--- a/pkgs/by-name/li/lirc/pythonpath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/Makefile.in w/Makefile.in
-index d039ed3e9d6a..c40e6eac56ae 100644
---- i/Makefile.in
-+++ w/Makefile.in
-@@ -493,7 +493,7 @@ AUTOMAKE_OPTIONS = 1.5 check-news dist-bzip2 -Wno-portability \
- 
- PYTHONPATH1 = $(abs_top_srcdir)/python-pkg/lirc:
- PYTHONPATH2 = $(abs_top_srcdir)/python-pkg/lirc/lib/.libs
--PYTHONPATH = $(PYTHONPATH1):$(PYTHONPATH2)
-+PYTHONPATH := $(PYTHONPATH):$(PYTHONPATH1):$(PYTHONPATH2)
- PYLINT = python3-pylint
- pylint_template = {path}:{line}: [{msg_id}({symbol}), {obj}] {msg}
- GIT_COMMIT = $(shell git log -1 --pretty=format:%h || echo UNKNOWN)
diff --git a/pkgs/by-name/li/lirc/ubuntu.diff b/pkgs/by-name/li/lirc/ubuntu.diff
deleted file mode 100644
index ff5cf048f85f..000000000000
--- a/pkgs/by-name/li/lirc/ubuntu.diff
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index d28c673..1cd0548 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -434,16 +434,7 @@ AC_CHECK_LIB([udev], [udev_device_new_from_device_id], [
-   LIBS="$LIBS $LIBUDEV_LIBS"
- ])
- 
--dnl Ubuntu's systemd pkg-config seems broken beyond repair. So:
--kernelversion=`cat /proc/version || echo "non-linux"`
--AS_CASE([$kernelversion],
--  [*Ubuntu*],[
--    AC_MSG_NOTICE([Hardwiring Ubuntu systemd setup])
--    AC_SUBST([systemdsystemunitdir], [/lib/systemd/system])
--    AM_CONDITIONAL([WITH_SYSTEMDSYSTEMUNITDIR], [true])
--  ],[*],[
--    SYSTEMD_SYSTEMUNITDIR
--])
-+SYSTEMD_SYSTEMUNITDIR
- 
- AC_ARG_WITH(lockdir,
-   [  --with-lockdir=DIR      Old-school device lock files in DIR (/var/lock{/lockdev})],
