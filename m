From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: move to pkgs/by-name
Date: Sun, 26 Jul 2026 16:24:19 +0000
Message-ID: <545999.patch.fd093df30723@nixpkgs.nixlore.dev>
In-Reply-To: <545999@nixpkgs.nixlore.dev>
References: <545999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545999/commits/fd093df307236f3c2c9a4d4ab6d8a01d65bcbe26
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/co/coreutils/CVE-2026-56391.patch |  45 +++
 .../by-name/co/coreutils/CVE-2026-56392.patch |  57 ++++
 pkgs/by-name/co/coreutils/package.nix         | 292 ++++++++++++++++++
 .../tools/misc/coreutils/CVE-2026-56391.patch |  45 ---
 .../tools/misc/coreutils/CVE-2026-56392.patch |  57 ----
 pkgs/tools/misc/coreutils/default.nix         | 292 ------------------
 pkgs/top-level/all-packages.nix               |  11 +-
 7 files changed, 399 insertions(+), 400 deletions(-)
 create mode 100644 pkgs/by-name/co/coreutils/CVE-2026-56391.patch
 create mode 100644 pkgs/by-name/co/coreutils/CVE-2026-56392.patch
 create mode 100644 pkgs/by-name/co/coreutils/package.nix
 delete mode 100644 pkgs/tools/misc/coreutils/CVE-2026-56391.patch
 delete mode 100644 pkgs/tools/misc/coreutils/CVE-2026-56392.patch
 delete mode 100644 pkgs/tools/misc/coreutils/default.nix

diff --git a/pkgs/by-name/co/coreutils/CVE-2026-56391.patch b/pkgs/by-name/co/coreutils/CVE-2026-56391.patch
new file mode 100644
index 000000000000..04f8d0506a13
--- /dev/null
+++ b/pkgs/by-name/co/coreutils/CVE-2026-56391.patch
@@ -0,0 +1,45 @@
+From d64e35a8a4c0e4608321433e0d84d917e4e36371 Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Tue, 28 Apr 2026 11:25:00 -0700
+Subject: [PATCH] uniq: fix read overrun with -w
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Problem reported by Michał Majchrowicz.
+* src/uniq.c (find_field): Fix typo.
+* tests/uniq/uniq.pl (add_z_variants): Test for the bug.
+---
+ src/uniq.c         | 4 ++--
+ tests/uniq/uniq.pl | 3 +++
+ 2 files changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/src/uniq.c b/src/uniq.c
+index 30463598a5..5834596f98 100644
+--- a/src/uniq.c
++++ b/src/uniq.c
+@@ -285,8 +285,8 @@ find_field (struct linebuffer const *line, idx_t *plen)
+   else
+     {
+       char *ep = lp;
+-      for (idx_t i = check_chars; 0 < i && lp < lim; i--)
+-        ep += mcel_scan (lp, lim).len;
++      for (idx_t i = check_chars; 0 < i && ep < lim; i--)
++        ep += mcel_scan (ep, lim).len;
+       len = ep - lp;
+     }
+ 
+diff --git a/tests/uniq/uniq.pl b/tests/uniq/uniq.pl
+index b558fb3ee2..0df7ec62d7 100755
+--- a/tests/uniq/uniq.pl
++++ b/tests/uniq/uniq.pl
+@@ -234,6 +234,9 @@ ($)
+         "  - 'separate'\n" .
+         "  - 'both'\n" .
+         "Try '$prog --help' for more information.\n"}],
++ # Test for read buffer overrun.
++ do { my $longline = "\360\237\230\200" . "A" x 255 . "\n";
++      ['146', '-w256', {IN  => $longline x 2}, {OUT => $longline}] },
+ );
+ 
+ # Locale related tests
diff --git a/pkgs/by-name/co/coreutils/CVE-2026-56392.patch b/pkgs/by-name/co/coreutils/CVE-2026-56392.patch
new file mode 100644
index 000000000000..8838ea5134c1
--- /dev/null
+++ b/pkgs/by-name/co/coreutils/CVE-2026-56392.patch
@@ -0,0 +1,57 @@
+From b60a159fdc5bfcf9988d3a4cb6f53abe8ad5d35d Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
+Date: Tue, 28 Apr 2026 20:33:10 +0100
+Subject: [PATCH] unexpand: fix heap overflow
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+* src/unexpand.c (unexpand): Use xinmalloc() to gracefully
+handle overflow.  Also use the runtime locale specific MB_CUR_MAX
+rather than the worst case MB_LEN_MAX.
+* tests/unexpand/mb.sh: Add a test case that fails in a default
+glibc build with either MB_CUR_MAX or MB_LEN_MAX.
+* NEWS: Mention the bug fix.
+Reported by Michał Majchrowicz.
+---
+ src/unexpand.c       | 2 +-
+ tests/unexpand/mb.sh | 8 ++++++++
+ 3 files changed, 9 insertions(+), 1 deletion(-)
+
+diff --git a/src/unexpand.c b/src/unexpand.c
+index 3cbff1b129..c859c17a3e 100644
+--- a/src/unexpand.c
++++ b/src/unexpand.c
+@@ -131,7 +131,7 @@ unexpand (void)
+   /* The worst case is a non-blank character, then one blank, then a
+      tab stop, then MAX_COLUMN_WIDTH - 1 blanks, then a non-blank; so
+      allocate MAX_COLUMN_WIDTH bytes to store the blanks.  */
+-  pending_blank = ximalloc (max_column_width * sizeof (char) * MB_LEN_MAX);
++  pending_blank = xinmalloc (max_column_width, MB_CUR_MAX);
+ 
+   while (true)
+     {
+diff --git a/tests/unexpand/mb.sh b/tests/unexpand/mb.sh
+index 76a2679035..076a1c1ae5 100755
+--- a/tests/unexpand/mb.sh
++++ b/tests/unexpand/mb.sh
+@@ -17,6 +17,7 @@
+ 
+ . "${srcdir=.}/tests/init.sh"; path_prepend_ ./src
+ print_ver_ unexpand printf
++getlimits_
+ 
+ test "$LOCALE_FR_UTF8" != none || skip_ "French UTF-8 locale not available"
+ export LC_ALL="$LOCALE_FR_UTF8"
+@@ -161,4 +162,11 @@ EOF
+ unexpand -a ./in ./in > out || fail=1
+ compare exp out > /dev/null 2>&1 || fail=1
+ 
++# Ensure overflow is handed gracefully
++# coreutils v9.11 induced a buffer overflow with mb_mul=4 (or 16).
++for mb_mul in 4 6; do
++  printf '   \n' | unexpand -t $(expr $SIZE_MAX / $mb_mul + 1) 2>err; ret=$?
++  test "$ret" = 1 || test "$ret" = 0 || { cat err; fail=1; }
++done
++
+ Exit $fail
diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
new file mode 100644
index 000000000000..9a47b436ae3d
--- /dev/null
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -0,0 +1,292 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  libiconv,
+  perl,
+  xz,
+  binlore,
+  gmpSupport ? true,
+  gmp,
+  aclSupport ? lib.meta.availableOn stdenv.hostPlatform acl,
+  acl,
+  attrSupport ? lib.meta.availableOn stdenv.hostPlatform attr,
+  attr,
+  selinuxSupport ? false,
+  libselinux,
+  libsepol,
+  # No openssl in default version, so openssl-induced rebuilds aren't too big.
+  # It makes *sum functions significantly faster.
+  minimal ? true,
+  withOpenssl ? !minimal,
+  openssl,
+  withPrefix ? false,
+  singleBinary ? "symlinks", # you can also pass "shebangs" or false
+  pkgsStatic,
+}:
+
+# Note: this package is used for bootstrapping fetchurl, and thus cannot use
+# fetchpatch! All mutable patches (generated by GitHub or cgit) that are needed
+# here should be included directly in Nixpkgs as files.
+
+assert aclSupport -> acl != null;
+assert selinuxSupport -> libselinux != null && libsepol != null;
+
+let
+  inherit (lib)
+    concatStringsSep
+    isString
+    optional
+    optionalAttrs
+    optionals
+    optionalString
+    ;
+  isCross = (stdenv.hostPlatform != stdenv.buildPlatform);
+  # stdbuf relies on an LD_PRELOAD shared library, so it is not built in
+  # static builds; drop it from the binlore override there.
+  #
+  # https://github.com/coreutils/coreutils/blob/6e812858bb8b5cc1a4c91b16502a3092ead1d72f/src/stdbuf.c#L389
+  stdbuf = optionalString (!stdenv.hostPlatform.isStatic) "stdbuf,";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coreutils" + (optionalString (!minimal) "-full");
+  version = "9.11";
+
+  src = fetchurl {
+    url = "mirror://gnu/coreutils/coreutils-${finalAttrs.version}.tar.xz";
+    hash = "sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=";
+  };
+
+  patches = [
+    ./CVE-2026-56391.patch
+    ./CVE-2026-56392.patch
+  ];
+
+  postPatch = ''
+    # The test tends to fail on btrfs, f2fs and maybe other unusual filesystems.
+    sed '2i echo Skipping dd sparse test && exit 77' -i ./tests/dd/sparse.sh
+    sed '2i echo Skipping du threshold test && exit 77' -i ./tests/du/threshold.sh
+    sed '2i echo Skipping cp reflink-auto test && exit 77' -i ./tests/cp/reflink-auto.sh
+    sed '2i echo Skipping cp sparse test && exit 77' -i ./tests/cp/sparse.sh
+    sed '2i echo Skipping env test && exit 77' -i ./tests/env/env.sh
+    sed '2i echo Skipping rm deep-2 test && exit 77' -i ./tests/rm/deep-2.sh
+    sed '2i echo Skipping du long-from-unreadable test && exit 77' -i ./tests/du/long-from-unreadable.sh
+
+    # The test tends to fail on cephfs
+    sed '2i echo Skipping df total-verify test && exit 77' -i ./tests/df/total-verify.sh
+
+    # Some target platforms, especially when building inside a container have
+    # issues with the inotify test.
+    sed '2i echo Skipping tail inotify dir recreate test && exit 77' -i ./tests/tail/inotify-dir-recreate.sh
+
+    # sandbox does not allow setgid
+    sed '2i echo Skipping chmod setgid test && exit 77' -i ./tests/chmod/setgid.sh
+    substituteInPlace ./tests/install/install-C.sh \
+      --replace 'mode3=2755' 'mode3=1755'
+
+    # Fails on systems with a rootfs. Looks like a bug in the test, see
+    # https://lists.gnu.org/archive/html/bug-coreutils/2019-12/msg00000.html
+    sed '2i print "Skipping df skip-rootfs test"; exit 77' -i ./tests/df/skip-rootfs.sh
+
+    # these tests fail in the unprivileged nix sandbox (without nix-daemon) as we break posix assumptions
+    for f in ./tests/chgrp/{basic.sh,recurse.sh,default-no-deref.sh,no-x.sh,posix-H.sh}; do
+      sed '2i echo Skipping chgrp && exit 77' -i "$f"
+    done
+    for f in gnulib-tests/{test-chown.c,test-fchownat.c,test-lchown.c}; do
+      echo "int main() { return 77; }" > "$f"
+    done
+
+    # We don't have localtime in the sandbox
+    for f in gnulib-tests/{test-localtime_r.c,test-localtime_r-mt.c}; do
+      echo "int main() { return 77; }" > "$f"
+    done
+
+    # These tests sometimes fail on ZFS-backed NFS filesystems
+    sed '2i echo "Skipping test: fails on zfs " && exit 77' -i gnulib-tests/test-file-has-acl-1.sh
+    sed '2i echo "Skipping test: fails on zfs " && exit 77' -i gnulib-tests/test-set-mode-acl-1.sh
+    sed '2i echo "Skipping test: ls/removed-directory" && exit 77' -i ./tests/ls/removed-directory.sh
+
+    # intermittent failures on builders, unknown reason
+    sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
+
+    # flaky on some filesystems due to non-deterministic disk usage
+    sed '2i echo Skipping du deref test && exit 77' -i ./tests/du/deref.sh
+    sed '2i echo Skipping du inacc-dir test && exit 77' -i ./tests/du/inacc-dir.sh
+
+    # fails when syscalls related to acl not being available, e.g. in sandboxed environment
+    sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
+  ''
+  + (optionalString (stdenv.hostPlatform.libc == "musl") (
+    concatStringsSep "\n" [
+      ''
+        echo "int main() { return 77; }" > gnulib-tests/test-parse-datetime.c
+        echo "int main() { return 77; }" > gnulib-tests/test-getlogin.c
+      ''
+    ]
+  ))
+  + (optionalString stdenv.hostPlatform.isAarch64 ''
+    # Sometimes fails: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-954462584
+    sed '2i echo Skipping cut huge range test && exit 77' -i ./tests/cut/cut-huge-range.sh
+  '')
+  + (optionalString stdenv.hostPlatform.isPower64
+    # test command fails to parse long fraction part on ppc64
+    # When fraction parsing is fixed, still wrong output due to fraction length mismatch
+    # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=78985
+    ''
+      sed '2i echo Skipping float sort-ing test && exit 77' -i ./tests/sort/sort-float.sh
+    ''
+  );
+
+  outputs = [
+    "out"
+    "info"
+  ];
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    perl
+    xz.bin
+  ];
+
+  buildInputs =
+    [ ]
+    ++ optional aclSupport acl
+    ++ optional attrSupport attr
+    ++ optional gmpSupport gmp
+    ++ optional withOpenssl openssl
+    ++ optionals selinuxSupport [
+      libselinux
+      libsepol
+    ]
+    # TODO(@Ericson2314): Investigate whether Darwin could benefit too
+    ++ optional (isCross && stdenv.hostPlatform.libc != "glibc") libiconv;
+
+  hardeningDisable = [ "trivialautovarinit" ];
+
+  configureFlags = [
+    "--with-packager=https://nixos.org"
+    "--with-selinux"
+    "--enable-install-program=kill,uptime"
+  ]
+  ++ optional (singleBinary != false) (
+    "--enable-single-binary" + optionalString (isString singleBinary) "=${singleBinary}"
+  )
+  ++ optional withOpenssl "--with-openssl"
+  ++ optional stdenv.hostPlatform.isSunOS "ac_cv_func_inotify_init=no"
+  ++ optional withPrefix "--program-prefix=g"
+  # the shipped configure script doesn't enable nls, but using autoreconfHook
+  # does so which breaks the build
+  ++ optional stdenv.hostPlatform.isDarwin "--disable-nls"
+  # The VMULL-based CRC implementation produces incorrect results on musl.
+  # https://lists.gnu.org/archive/html/bug-coreutils/2025-02/msg00046.html
+  ++ optional (
+    stdenv.hostPlatform.config == "aarch64-unknown-linux-musl"
+  ) "utils_cv_vmull_intrinsic_exists=no"
+  ++ optionals (isCross && stdenv.hostPlatform.libc == "glibc") [
+    # TODO(19b98110126fde7cbb1127af7e3fe1568eacad3d): Needed for fstatfs() I
+    # don't know why it is not properly detected cross building with glibc.
+    "fu_cv_sys_stat_statfs2_bsize=yes"
+  ]
+  # /proc/uptime is available on Linux and produces accurate results even if
+  # the boot time is set to the epoch because the system has no RTC. We
+  # explicitly enable it for cases where it can't be detected automatically,
+  # such as when cross-compiling.
+  ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes";
+
+  # The tests are known broken on Cygwin
+  # (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19025),
+  # Darwin (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19351),
+  # and {Open,Free}BSD.
+  # With non-standard storeDir: https://github.com/NixOS/nix/issues/512
+  doCheck =
+    (!isCross)
+    && (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.libc == "musl")
+    && !stdenv.hostPlatform.isAarch32;
+
+  enableParallelBuilding = true;
+
+  env = {
+    NIX_LDFLAGS = optionalString selinuxSupport "-lsepol";
+    FORCE_UNSAFE_CONFIGURE = optionalString stdenv.hostPlatform.isSunOS "1";
+    NIX_CFLAGS_COMPILE = toString (
+      [ ]
+      # Work around a bogus warning in conjunction with musl.
+      ++ optional stdenv.hostPlatform.isMusl "-Wno-error"
+      ++ optional stdenv.hostPlatform.isAndroid "-D__USE_FORTIFY_LEVEL=0"
+      # gnulib does not consider Clang-specific warnings to be bugs:
+      # https://lists.gnu.org/r/bug-gnulib/2025-06/msg00325.html
+      # TODO: find out why these are happening on cygwin, which is gcc
+      ++ optional (stdenv.cc.isClang || stdenv.hostPlatform.isCygwin) "-Wno-error=format-security"
+    );
+  }
+  // optionalAttrs isCross {
+    # Prevents attempts of running 'help2man' on cross-built binaries.
+    PERL = "missing";
+  };
+
+  # Works around a bug with 8.26:
+  # Makefile:3440: *** Recursive variable 'INSTALL' references itself (eventually).  Stop.
+  preInstall = optionalString isCross ''
+    sed -i Makefile -e 's|^INSTALL =.*|INSTALL = ${buildPackages.coreutils}/bin/install -c|'
+  '';
+
+  postInstall =
+    optionalString (isCross && !minimal) ''
+      rm $out/share/man/man1/*
+      cp ${buildPackages.coreutils-full}/share/man/man1/* $out/share/man/man1
+    ''
+    # du: 8.7 M locale + 0.4 M man pages
+    + optionalString minimal ''
+      rm -r "$out/share"
+    '';
+
+  passthru = {
+    tests = {
+      static = pkgsStatic.coreutils;
+    };
+  }
+  // optionalAttrs (singleBinary != false) {
+    # everything in the single binary gets the same verdict, so we
+    # override _that case_ with verdicts from separate binaries.
+    #
+    # binlore only spots exec in runcon on some platforms (i.e., not
+    # darwin; see comment on inverse case below)
+    binlore.out = binlore.synthesize finalAttrs.finalPackage ''
+      execer can bin/${
+        if withPrefix then "g" else ""
+      }{chroot,env,install,nice,nohup,runcon,sort,split,${stdbuf}timeout}
+      execer cannot bin/${
+        if withPrefix then "g" else ""
+      }{[,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
+    '';
+  }
+  // optionalAttrs (singleBinary == false) {
+    # binlore only spots exec in runcon on some platforms (i.e., not
+    # darwin; I have a note that the behavior may need selinux?).
+    # hard-set it so people working on macOS don't miss cases of
+    # runcon until ofBorg fails.
+    binlore.out = binlore.synthesize finalAttrs.finalPackage ''
+      execer can bin/${if withPrefix then "g" else ""}runcon
+    '';
+  };
+
+  meta = {
+    homepage = "https://www.gnu.org/software/coreutils/";
+    description = "GNU Core Utilities";
+    longDescription = ''
+      The GNU Core Utilities are the basic file, shell and text manipulation
+      utilities of the GNU operating system. These are the core utilities which
+      are expected to exist on every operating system.
+    '';
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      das_j
+      mdaniels5757
+    ];
+    teams = [ lib.teams.security-review ];
+    platforms = with lib.platforms; unix ++ windows;
+    priority = 10;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
+  };
+})
diff --git a/pkgs/tools/misc/coreutils/CVE-2026-56391.patch b/pkgs/tools/misc/coreutils/CVE-2026-56391.patch
deleted file mode 100644
index 04f8d0506a13..000000000000
--- a/pkgs/tools/misc/coreutils/CVE-2026-56391.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From d64e35a8a4c0e4608321433e0d84d917e4e36371 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Tue, 28 Apr 2026 11:25:00 -0700
-Subject: [PATCH] uniq: fix read overrun with -w
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Problem reported by Michał Majchrowicz.
-* src/uniq.c (find_field): Fix typo.
-* tests/uniq/uniq.pl (add_z_variants): Test for the bug.
----
- src/uniq.c         | 4 ++--
- tests/uniq/uniq.pl | 3 +++
- 2 files changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/src/uniq.c b/src/uniq.c
-index 30463598a5..5834596f98 100644
---- a/src/uniq.c
-+++ b/src/uniq.c
-@@ -285,8 +285,8 @@ find_field (struct linebuffer const *line, idx_t *plen)
-   else
-     {
-       char *ep = lp;
--      for (idx_t i = check_chars; 0 < i && lp < lim; i--)
--        ep += mcel_scan (lp, lim).len;
-+      for (idx_t i = check_chars; 0 < i && ep < lim; i--)
-+        ep += mcel_scan (ep, lim).len;
-       len = ep - lp;
-     }
- 
-diff --git a/tests/uniq/uniq.pl b/tests/uniq/uniq.pl
-index b558fb3ee2..0df7ec62d7 100755
---- a/tests/uniq/uniq.pl
-+++ b/tests/uniq/uniq.pl
-@@ -234,6 +234,9 @@ ($)
-         "  - 'separate'\n" .
-         "  - 'both'\n" .
-         "Try '$prog --help' for more information.\n"}],
-+ # Test for read buffer overrun.
-+ do { my $longline = "\360\237\230\200" . "A" x 255 . "\n";
-+      ['146', '-w256', {IN  => $longline x 2}, {OUT => $longline}] },
- );
- 
- # Locale related tests
diff --git a/pkgs/tools/misc/coreutils/CVE-2026-56392.patch b/pkgs/tools/misc/coreutils/CVE-2026-56392.patch
deleted file mode 100644
index 8838ea5134c1..000000000000
--- a/pkgs/tools/misc/coreutils/CVE-2026-56392.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From b60a159fdc5bfcf9988d3a4cb6f53abe8ad5d35d Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
-Date: Tue, 28 Apr 2026 20:33:10 +0100
-Subject: [PATCH] unexpand: fix heap overflow
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-* src/unexpand.c (unexpand): Use xinmalloc() to gracefully
-handle overflow.  Also use the runtime locale specific MB_CUR_MAX
-rather than the worst case MB_LEN_MAX.
-* tests/unexpand/mb.sh: Add a test case that fails in a default
-glibc build with either MB_CUR_MAX or MB_LEN_MAX.
-* NEWS: Mention the bug fix.
-Reported by Michał Majchrowicz.
----
- src/unexpand.c       | 2 +-
- tests/unexpand/mb.sh | 8 ++++++++
- 3 files changed, 9 insertions(+), 1 deletion(-)
-
-diff --git a/src/unexpand.c b/src/unexpand.c
-index 3cbff1b129..c859c17a3e 100644
---- a/src/unexpand.c
-+++ b/src/unexpand.c
-@@ -131,7 +131,7 @@ unexpand (void)
-   /* The worst case is a non-blank character, then one blank, then a
-      tab stop, then MAX_COLUMN_WIDTH - 1 blanks, then a non-blank; so
-      allocate MAX_COLUMN_WIDTH bytes to store the blanks.  */
--  pending_blank = ximalloc (max_column_width * sizeof (char) * MB_LEN_MAX);
-+  pending_blank = xinmalloc (max_column_width, MB_CUR_MAX);
- 
-   while (true)
-     {
-diff --git a/tests/unexpand/mb.sh b/tests/unexpand/mb.sh
-index 76a2679035..076a1c1ae5 100755
---- a/tests/unexpand/mb.sh
-+++ b/tests/unexpand/mb.sh
-@@ -17,6 +17,7 @@
- 
- . "${srcdir=.}/tests/init.sh"; path_prepend_ ./src
- print_ver_ unexpand printf
-+getlimits_
- 
- test "$LOCALE_FR_UTF8" != none || skip_ "French UTF-8 locale not available"
- export LC_ALL="$LOCALE_FR_UTF8"
-@@ -161,4 +162,11 @@ EOF
- unexpand -a ./in ./in > out || fail=1
- compare exp out > /dev/null 2>&1 || fail=1
- 
-+# Ensure overflow is handed gracefully
-+# coreutils v9.11 induced a buffer overflow with mb_mul=4 (or 16).
-+for mb_mul in 4 6; do
-+  printf '   \n' | unexpand -t $(expr $SIZE_MAX / $mb_mul + 1) 2>err; ret=$?
-+  test "$ret" = 1 || test "$ret" = 0 || { cat err; fail=1; }
-+done
-+
- Exit $fail
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
deleted file mode 100644
index 9a47b436ae3d..000000000000
--- a/pkgs/tools/misc/coreutils/default.nix
+++ /dev/null
@@ -1,292 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-  libiconv,
-  perl,
-  xz,
-  binlore,
-  gmpSupport ? true,
-  gmp,
-  aclSupport ? lib.meta.availableOn stdenv.hostPlatform acl,
-  acl,
-  attrSupport ? lib.meta.availableOn stdenv.hostPlatform attr,
-  attr,
-  selinuxSupport ? false,
-  libselinux,
-  libsepol,
-  # No openssl in default version, so openssl-induced rebuilds aren't too big.
-  # It makes *sum functions significantly faster.
-  minimal ? true,
-  withOpenssl ? !minimal,
-  openssl,
-  withPrefix ? false,
-  singleBinary ? "symlinks", # you can also pass "shebangs" or false
-  pkgsStatic,
-}:
-
-# Note: this package is used for bootstrapping fetchurl, and thus cannot use
-# fetchpatch! All mutable patches (generated by GitHub or cgit) that are needed
-# here should be included directly in Nixpkgs as files.
-
-assert aclSupport -> acl != null;
-assert selinuxSupport -> libselinux != null && libsepol != null;
-
-let
-  inherit (lib)
-    concatStringsSep
-    isString
-    optional
-    optionalAttrs
-    optionals
-    optionalString
-    ;
-  isCross = (stdenv.hostPlatform != stdenv.buildPlatform);
-  # stdbuf relies on an LD_PRELOAD shared library, so it is not built in
-  # static builds; drop it from the binlore override there.
-  #
-  # https://github.com/coreutils/coreutils/blob/6e812858bb8b5cc1a4c91b16502a3092ead1d72f/src/stdbuf.c#L389
-  stdbuf = optionalString (!stdenv.hostPlatform.isStatic) "stdbuf,";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "coreutils" + (optionalString (!minimal) "-full");
-  version = "9.11";
-
-  src = fetchurl {
-    url = "mirror://gnu/coreutils/coreutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=";
-  };
-
-  patches = [
-    ./CVE-2026-56391.patch
-    ./CVE-2026-56392.patch
-  ];
-
-  postPatch = ''
-    # The test tends to fail on btrfs, f2fs and maybe other unusual filesystems.
-    sed '2i echo Skipping dd sparse test && exit 77' -i ./tests/dd/sparse.sh
-    sed '2i echo Skipping du threshold test && exit 77' -i ./tests/du/threshold.sh
-    sed '2i echo Skipping cp reflink-auto test && exit 77' -i ./tests/cp/reflink-auto.sh
-    sed '2i echo Skipping cp sparse test && exit 77' -i ./tests/cp/sparse.sh
-    sed '2i echo Skipping env test && exit 77' -i ./tests/env/env.sh
-    sed '2i echo Skipping rm deep-2 test && exit 77' -i ./tests/rm/deep-2.sh
-    sed '2i echo Skipping du long-from-unreadable test && exit 77' -i ./tests/du/long-from-unreadable.sh
-
-    # The test tends to fail on cephfs
-    sed '2i echo Skipping df total-verify test && exit 77' -i ./tests/df/total-verify.sh
-
-    # Some target platforms, especially when building inside a container have
-    # issues with the inotify test.
-    sed '2i echo Skipping tail inotify dir recreate test && exit 77' -i ./tests/tail/inotify-dir-recreate.sh
-
-    # sandbox does not allow setgid
-    sed '2i echo Skipping chmod setgid test && exit 77' -i ./tests/chmod/setgid.sh
-    substituteInPlace ./tests/install/install-C.sh \
-      --replace 'mode3=2755' 'mode3=1755'
-
-    # Fails on systems with a rootfs. Looks like a bug in the test, see
-    # https://lists.gnu.org/archive/html/bug-coreutils/2019-12/msg00000.html
-    sed '2i print "Skipping df skip-rootfs test"; exit 77' -i ./tests/df/skip-rootfs.sh
-
-    # these tests fail in the unprivileged nix sandbox (without nix-daemon) as we break posix assumptions
-    for f in ./tests/chgrp/{basic.sh,recurse.sh,default-no-deref.sh,no-x.sh,posix-H.sh}; do
-      sed '2i echo Skipping chgrp && exit 77' -i "$f"
-    done
-    for f in gnulib-tests/{test-chown.c,test-fchownat.c,test-lchown.c}; do
-      echo "int main() { return 77; }" > "$f"
-    done
-
-    # We don't have localtime in the sandbox
-    for f in gnulib-tests/{test-localtime_r.c,test-localtime_r-mt.c}; do
-      echo "int main() { return 77; }" > "$f"
-    done
-
-    # These tests sometimes fail on ZFS-backed NFS filesystems
-    sed '2i echo "Skipping test: fails on zfs " && exit 77' -i gnulib-tests/test-file-has-acl-1.sh
-    sed '2i echo "Skipping test: fails on zfs " && exit 77' -i gnulib-tests/test-set-mode-acl-1.sh
-    sed '2i echo "Skipping test: ls/removed-directory" && exit 77' -i ./tests/ls/removed-directory.sh
-
-    # intermittent failures on builders, unknown reason
-    sed '2i echo Skipping du basic test && exit 77' -i ./tests/du/basic.sh
-
-    # flaky on some filesystems due to non-deterministic disk usage
-    sed '2i echo Skipping du deref test && exit 77' -i ./tests/du/deref.sh
-    sed '2i echo Skipping du inacc-dir test && exit 77' -i ./tests/du/inacc-dir.sh
-
-    # fails when syscalls related to acl not being available, e.g. in sandboxed environment
-    sed '2i echo Skipping ls -al with acl test && exit 77' -i ./tests/ls/acl.sh
-  ''
-  + (optionalString (stdenv.hostPlatform.libc == "musl") (
-    concatStringsSep "\n" [
-      ''
-        echo "int main() { return 77; }" > gnulib-tests/test-parse-datetime.c
-        echo "int main() { return 77; }" > gnulib-tests/test-getlogin.c
-      ''
-    ]
-  ))
-  + (optionalString stdenv.hostPlatform.isAarch64 ''
-    # Sometimes fails: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-954462584
-    sed '2i echo Skipping cut huge range test && exit 77' -i ./tests/cut/cut-huge-range.sh
-  '')
-  + (optionalString stdenv.hostPlatform.isPower64
-    # test command fails to parse long fraction part on ppc64
-    # When fraction parsing is fixed, still wrong output due to fraction length mismatch
-    # https://debbugs.gnu.org/cgi/bugreport.cgi?bug=78985
-    ''
-      sed '2i echo Skipping float sort-ing test && exit 77' -i ./tests/sort/sort-float.sh
-    ''
-  );
-
-  outputs = [
-    "out"
-    "info"
-  ];
-  separateDebugInfo = true;
-
-  nativeBuildInputs = [
-    perl
-    xz.bin
-  ];
-
-  buildInputs =
-    [ ]
-    ++ optional aclSupport acl
-    ++ optional attrSupport attr
-    ++ optional gmpSupport gmp
-    ++ optional withOpenssl openssl
-    ++ optionals selinuxSupport [
-      libselinux
-      libsepol
-    ]
-    # TODO(@Ericson2314): Investigate whether Darwin could benefit too
-    ++ optional (isCross && stdenv.hostPlatform.libc != "glibc") libiconv;
-
-  hardeningDisable = [ "trivialautovarinit" ];
-
-  configureFlags = [
-    "--with-packager=https://nixos.org"
-    "--with-selinux"
-    "--enable-install-program=kill,uptime"
-  ]
-  ++ optional (singleBinary != false) (
-    "--enable-single-binary" + optionalString (isString singleBinary) "=${singleBinary}"
-  )
-  ++ optional withOpenssl "--with-openssl"
-  ++ optional stdenv.hostPlatform.isSunOS "ac_cv_func_inotify_init=no"
-  ++ optional withPrefix "--program-prefix=g"
-  # the shipped configure script doesn't enable nls, but using autoreconfHook
-  # does so which breaks the build
-  ++ optional stdenv.hostPlatform.isDarwin "--disable-nls"
-  # The VMULL-based CRC implementation produces incorrect results on musl.
-  # https://lists.gnu.org/archive/html/bug-coreutils/2025-02/msg00046.html
-  ++ optional (
-    stdenv.hostPlatform.config == "aarch64-unknown-linux-musl"
-  ) "utils_cv_vmull_intrinsic_exists=no"
-  ++ optionals (isCross && stdenv.hostPlatform.libc == "glibc") [
-    # TODO(19b98110126fde7cbb1127af7e3fe1568eacad3d): Needed for fstatfs() I
-    # don't know why it is not properly detected cross building with glibc.
-    "fu_cv_sys_stat_statfs2_bsize=yes"
-  ]
-  # /proc/uptime is available on Linux and produces accurate results even if
-  # the boot time is set to the epoch because the system has no RTC. We
-  # explicitly enable it for cases where it can't be detected automatically,
-  # such as when cross-compiling.
-  ++ optional stdenv.hostPlatform.isLinux "gl_cv_have_proc_uptime=yes";
-
-  # The tests are known broken on Cygwin
-  # (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19025),
-  # Darwin (http://article.gmane.org/gmane.comp.gnu.core-utils.bugs/19351),
-  # and {Open,Free}BSD.
-  # With non-standard storeDir: https://github.com/NixOS/nix/issues/512
-  doCheck =
-    (!isCross)
-    && (stdenv.hostPlatform.libc == "glibc" || stdenv.hostPlatform.libc == "musl")
-    && !stdenv.hostPlatform.isAarch32;
-
-  enableParallelBuilding = true;
-
-  env = {
-    NIX_LDFLAGS = optionalString selinuxSupport "-lsepol";
-    FORCE_UNSAFE_CONFIGURE = optionalString stdenv.hostPlatform.isSunOS "1";
-    NIX_CFLAGS_COMPILE = toString (
-      [ ]
-      # Work around a bogus warning in conjunction with musl.
-      ++ optional stdenv.hostPlatform.isMusl "-Wno-error"
-      ++ optional stdenv.hostPlatform.isAndroid "-D__USE_FORTIFY_LEVEL=0"
-      # gnulib does not consider Clang-specific warnings to be bugs:
-      # https://lists.gnu.org/r/bug-gnulib/2025-06/msg00325.html
-      # TODO: find out why these are happening on cygwin, which is gcc
-      ++ optional (stdenv.cc.isClang || stdenv.hostPlatform.isCygwin) "-Wno-error=format-security"
-    );
-  }
-  // optionalAttrs isCross {
-    # Prevents attempts of running 'help2man' on cross-built binaries.
-    PERL = "missing";
-  };
-
-  # Works around a bug with 8.26:
-  # Makefile:3440: *** Recursive variable 'INSTALL' references itself (eventually).  Stop.
-  preInstall = optionalString isCross ''
-    sed -i Makefile -e 's|^INSTALL =.*|INSTALL = ${buildPackages.coreutils}/bin/install -c|'
-  '';
-
-  postInstall =
-    optionalString (isCross && !minimal) ''
-      rm $out/share/man/man1/*
-      cp ${buildPackages.coreutils-full}/share/man/man1/* $out/share/man/man1
-    ''
-    # du: 8.7 M locale + 0.4 M man pages
-    + optionalString minimal ''
-      rm -r "$out/share"
-    '';
-
-  passthru = {
-    tests = {
-      static = pkgsStatic.coreutils;
-    };
-  }
-  // optionalAttrs (singleBinary != false) {
-    # everything in the single binary gets the same verdict, so we
-    # override _that case_ with verdicts from separate binaries.
-    #
-    # binlore only spots exec in runcon on some platforms (i.e., not
-    # darwin; see comment on inverse case below)
-    binlore.out = binlore.synthesize finalAttrs.finalPackage ''
-      execer can bin/${
-        if withPrefix then "g" else ""
-      }{chroot,env,install,nice,nohup,runcon,sort,split,${stdbuf}timeout}
-      execer cannot bin/${
-        if withPrefix then "g" else ""
-      }{[,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
-    '';
-  }
-  // optionalAttrs (singleBinary == false) {
-    # binlore only spots exec in runcon on some platforms (i.e., not
-    # darwin; I have a note that the behavior may need selinux?).
-    # hard-set it so people working on macOS don't miss cases of
-    # runcon until ofBorg fails.
-    binlore.out = binlore.synthesize finalAttrs.finalPackage ''
-      execer can bin/${if withPrefix then "g" else ""}runcon
-    '';
-  };
-
-  meta = {
-    homepage = "https://www.gnu.org/software/coreutils/";
-    description = "GNU Core Utilities";
-    longDescription = ''
-      The GNU Core Utilities are the basic file, shell and text manipulation
-      utilities of the GNU operating system. These are the core utilities which
-      are expected to exist on every operating system.
-    '';
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      das_j
-      mdaniels5757
-    ];
-    teams = [ lib.teams.security-review ];
-    platforms = with lib.platforms; unix ++ windows;
-    priority = 10;
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d1176e60ba4..b235d4e5aa23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1845,12 +1845,11 @@ with pkgs;
 
   comet-gog_heroic = callPackage ../by-name/co/comet-gog/package.nix { comet-gog_kind = "heroic"; };
 
-  coreutils = callPackage ../tools/misc/coreutils { };
-
-  # The coreutils above are built with dependencies from
-  # bootstrapping. We cannot override it here, because that pulls in
-  # openssl from the previous stage as well.
-  coreutils-full = callPackage ../tools/misc/coreutils { minimal = false; };
+  # The `coreutils` package (in pkgs/by-name) is built with dependencies from
+  # bootstrapping. We cannot override it for `coreutils-full`, because that
+  # pulls in openssl from the previous stage as well.
+  # `coreutils-prefixed` does not use openssl, though, so it can be overridden.
+  coreutils-full = callPackage ../by-name/co/coreutils/package.nix { minimal = false; };
   coreutils-prefixed = coreutils.override {
     withPrefix = true;
     singleBinary = false;
