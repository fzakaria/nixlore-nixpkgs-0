From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: 9.10 -> 9.11
Date: Wed, 22 Apr 2026 23:16:24 +0000
Message-ID: <512586.patch.afa2ed4af838@nixpkgs.nixlore.dev>
In-Reply-To: <512586@nixpkgs.nixlore.dev>
References: <512586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512586/commits/afa2ed4af838f8eed9c60c1b30f527333f4a1bad
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lists.gnu.org/archive/html/coreutils-announce/2026-04/msg00000.html
---
 pkgs/tools/misc/coreutils/default.nix         | 24 ++---
 .../misc/coreutils/fix-kill-doctest.patch     | 61 ------------
 .../misc/coreutils/tests-notty-sighup.patch   | 92 -------------------
 3 files changed, 9 insertions(+), 168 deletions(-)
 delete mode 100644 pkgs/tools/misc/coreutils/fix-kill-doctest.patch
 delete mode 100644 pkgs/tools/misc/coreutils/tests-notty-sighup.patch

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 5b7f31d84bf3..639f10ab32e0 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -16,7 +16,6 @@
   selinuxSupport ? false,
   libselinux,
   libsepol,
-  texinfo,
   # No openssl in default version, so openssl-induced rebuilds aren't too big.
   # It makes *sum functions significantly faster.
   minimal ? true,
@@ -46,21 +45,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coreutils" + (optionalString (!minimal) "-full");
-  version = "9.10"; # TODO: remove texinfo dep and the patches on next release.
+  version = "9.11";
 
   src = fetchurl {
     url = "mirror://gnu/coreutils/coreutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FlNamt8LEANzZOLWEqrT2fTso6NElJztdNEvr0vVHSU=";
+    hash = "sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=";
   };
 
-  patches = [
-    ./fix-kill-doctest.patch
-    # See https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275,
-    # https://github.com/NixOS/nixpkgs/issues/495290,
-    # and https://debbugs.gnu.org/cgi/bugreport.cgi?bug=80477
-    ./tests-notty-sighup.patch
-  ];
-
   postPatch = ''
     # The test tends to fail on btrfs, f2fs and maybe other unusual filesystems.
     sed '2i echo Skipping dd sparse test && exit 77' -i ./tests/dd/sparse.sh
@@ -144,7 +135,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     perl
-    texinfo
     xz.bin
   ];
 
@@ -249,8 +239,12 @@ stdenv.mkDerivation (finalAttrs: {
       # binlore only spots exec in runcon on some platforms (i.e., not
       # darwin; see comment on inverse case below)
       binlore.out = binlore.synthesize finalAttrs.finalPackage ''
-        execer can bin/{chroot,env,install,nice,nohup,runcon,sort,split,stdbuf,timeout}
-        execer cannot bin/{[,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
+        execer can bin/${
+          if withPrefix then "g" else ""
+        }{chroot,env,install,nice,nohup,runcon,sort,split,stdbuf,timeout}
+        execer cannot bin/${
+          if withPrefix then "g" else ""
+        }{[,b2sum,base32,base64,basename,basenc,cat,chcon,chgrp,chmod,chown,cksum,comm,cp,csplit,cut,date,dd,df,dir,dircolors,dirname,du,echo,expand,expr,factor,false,fmt,fold,groups,head,hostid,id,join,kill,link,ln,logname,ls,md5sum,mkdir,mkfifo,mknod,mktemp,mv,nl,nproc,numfmt,od,paste,pathchk,pinky,pr,printenv,printf,ptx,pwd,readlink,realpath,rm,rmdir,seq,sha1sum,sha224sum,sha256sum,sha384sum,sha512sum,shred,shuf,sleep,stat,stty,sum,sync,tac,tail,tee,test,touch,tr,true,truncate,tsort,tty,uname,unexpand,uniq,unlink,uptime,users,vdir,wc,who,whoami,yes}
       '';
     }
     // optionalAttrs (singleBinary == false) {
@@ -259,7 +253,7 @@ stdenv.mkDerivation (finalAttrs: {
       # hard-set it so people working on macOS don't miss cases of
       # runcon until ofBorg fails.
       binlore.out = binlore.synthesize finalAttrs.finalPackage ''
-        execer can bin/runcon
+        execer can bin/${if withPrefix then "g" else ""}runcon
       '';
     };
 
diff --git a/pkgs/tools/misc/coreutils/fix-kill-doctest.patch b/pkgs/tools/misc/coreutils/fix-kill-doctest.patch
deleted file mode 100644
index 1e54ed3fc783..000000000000
--- a/pkgs/tools/misc/coreutils/fix-kill-doctest.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 088c011bfc66643a16b22db77a3c458bb7412ea2 Mon Sep 17 00:00:00 2001
-From: Collin Funk <collin.funk1@gmail.com>
-Date: Thu, 5 Feb 2026 21:18:25 -0800
-Subject: [PATCH] doc: kill: adjust documentation to produce html anchors for
- --help
-
-* doc/coreutils.texi (kill invocation): Adjust documentation to use the
-@optItem macros.
-Fixes https://bugs.gnu.org/80339
-Fixes https://github.com/coreutils/coreutils/issues/185
----
- doc/coreutils.texi | 36 ++++++++++++++++++++++++------------
- 1 file changed, 24 insertions(+), 12 deletions(-)
-
-diff --git a/doc/coreutils.texi b/doc/coreutils.texi
-index a02e8d73b0..4559307462 100644
---- a/doc/coreutils.texi
-+++ b/doc/coreutils.texi
-@@ -18354,18 +18354,30 @@ The first form of the @command{kill} command succeeds if every @var{pid}
- argument specifies at least one process that the signal was sent to.
- 
- The second form of the @command{kill} command lists signal information.
--Either the @option{-l} or @option{--list} option, or the @option{-t}
--or @option{--table} option must be specified.  Without any
--@var{signal} argument, all supported signals are listed.  The output
--of @option{-l} or @option{--list} is a list of the signal names, one
--per line; if @var{signal} is already a name, the signal number is
--printed instead.  The output of @option{-t} or @option{--table} is a
--table of signal numbers, names, and descriptions.  This form of the
--@command{kill} command succeeds if all @var{signal} arguments are valid
--and if there is no output error.
--
--The @command{kill} command also supports the @option{--help} and
--@option{--version} options.  @xref{Common options}.
-+This form of the @command{kill} command succeeds if all @var{signal}
-+arguments are valid and if there is no output error.
-+
-+The program accepts the following options.  Also see @ref{Common options}.
-+
-+@table @samp
-+
-+@optAnchor{kill,-SIGNAL}
-+@optItem{kill,-s,}
-+@optItemx{kill,--signal,}
-+Specify the name or number of the signal to be sent.
-+
-+@optItem{kill,-l,}
-+@optItemx{kill,--list,}
-+List the supported signal names one per line if the @var{signal} option
-+is omitted.  If one or more @var{signal} options are provided, they are
-+converted between signal names and signal numbers.
-+
-+@optItem{kill,-t,}
-+@optItemx{kill,--table,}
-+This option behaves the same way as @option{--list} except it prints a
-+table of signal numbers, names, and descriptions.
-+
-+@end table
- 
- A @var{signal} may be a signal name like @samp{HUP}, or a signal
- number like @samp{1}, or an exit status of a process terminated by the
diff --git a/pkgs/tools/misc/coreutils/tests-notty-sighup.patch b/pkgs/tools/misc/coreutils/tests-notty-sighup.patch
deleted file mode 100644
index 8c3d974f654e..000000000000
--- a/pkgs/tools/misc/coreutils/tests-notty-sighup.patch
+++ /dev/null
@@ -1,92 +0,0 @@
-From 3402c32b97c0d16138c6753c8268ba97d604eb43 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
-Date: Tue, 24 Feb 2026 15:44:41 +0000
-Subject: [PATCH] tests: fix job control triggering test termination
-
-This avoids the test harness being terminated like:
-  make[1]: *** [Makefile:24419: check-recursive] Hangup
-  make[3]: *** [Makefile:24668: check-TESTS] Hangup
-  make: *** [Makefile:24922: check] Hangup
-  make[2]: *** [Makefile:24920: check-am] Hangup
-  make[4]: *** [Makefile:24685: tests/misc/usage_vs_refs.log] Error 129
-  ...
-
-This happened sometimes when the tests were being run non interactively.
-For example when run like:
-
-  setsid make TESTS="tests/timeout/timeout.sh \
-   tests/tail/overlay-headers.sh" SUBDIRS=. -j2 check
-
-Note the race window can be made bigger by adding a sleep
-after tail is stopped in overlay-headers.sh
-
-The race can trigger the kernel to induce its job control
-mechanism to prevent stuck processes.
-I.e. where it sends SIGHUP + SIGCONT to a process group
-when it determines that group may become orphaned,
-and there are stopped processes in that group.
-
-* tests/tail/overlay-headers.sh: Use setsid(1) to keep the stopped
-tail process in a separate process group, thus avoiding any kernel
-job control protection mechanism.
-* tests/timeout/timeout.sh: Use setsid(1) to avoid the kernel
-checking the main process group when sleep(1) is reparented.
-Fixes https://bugs.gnu.org/80477
----
- tests/tail/overlay-headers.sh | 10 ++++++++--
- tests/timeout/timeout.sh      | 11 ++++++++---
- 2 files changed, 16 insertions(+), 5 deletions(-)
-
-diff --git a/tests/tail/overlay-headers.sh b/tests/tail/overlay-headers.sh
-index be9b6a7df..52c7da056 100755
---- a/tests/tail/overlay-headers.sh
-+++ b/tests/tail/overlay-headers.sh
-@@ -20,6 +20,8 @@
- . "${srcdir=.}/tests/init.sh"; path_prepend_ ./src
- print_ver_ tail sleep
- 
-+setsid true || skip_ 'setsid required to control groups'
-+
- # Function to count number of lines from tail
- # while ignoring transient errors due to resource limits
- countlines_ ()
-@@ -54,8 +56,12 @@ echo start > file2 || framework_failure_
- env sleep 60 & sleep=$!
- 
- # Note don't use timeout(1) here as it currently
--# does not propagate SIGCONT
--tail $fastpoll --pid=$sleep -f file1 file2 > out & pid=$!
-+# does not propagate SIGCONT.
-+# Note use setsid here to ensure we're in a separate process group
-+# as we're going to STOP this tail process, and this can trigger
-+# the kernel to send SIGHUP to a group if other tests have
-+# processes that are reparented. (See tests/timeout/timeout.sh).
-+setsid tail $fastpoll --pid=$sleep -f file1 file2 > out & pid=$!
- 
- # Ensure tail is running
- kill -0 $pid || fail=1
-diff --git a/tests/timeout/timeout.sh b/tests/timeout/timeout.sh
-index 9a395416b..fbb043312 100755
---- a/tests/timeout/timeout.sh
-+++ b/tests/timeout/timeout.sh
-@@ -56,9 +56,14 @@ returns_ 124 timeout --foreground -s0 -k1 .1 sleep 10 && fail=1
- ) || fail=1
- 
- # Don't be confused when starting off with a child (Bug#9098).
--out=$(sleep .1 & exec timeout .5 sh -c 'sleep 2; echo foo')
--status=$?
--test "$out" = "" && test $status = 124 || fail=1
-+# Use setsid to avoid sleep being in the test's process group, as
-+# upon reparenting it can trigger an orphaned process group SIGHUP
-+# (if there were stopped processes in other tests).
-+if setsid true; then
-+  out=$(setsid sleep .1 & exec timeout .5 sh -c 'sleep 2; echo foo')
-+  status=$?
-+  test "$out" = "" && test $status = 124 || fail=1
-+fi
- 
- # Verify --verbose output
- cat > exp <<\EOF
--- 
-2.53.0
-
