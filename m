From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdbm: 1.25 -> 1.26
Date: Sun, 10 Aug 2025 18:32:25 +0000
Message-ID: <432586.patch.32a82178cc8e@nixpkgs.nixlore.dev>
In-Reply-To: <432586@nixpkgs.nixlore.dev>
References: <432586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432586/commits/32a82178cc8efc10afa79a8f10debba08aeefd54
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://savannah.gnu.org/news/?id=10796
---
 .../gd/gdbm/freebsd-patch-src-lock-c.patch    |  37 ----
 pkgs/by-name/gd/gdbm/package.nix              |  15 +-
 .../upstream-darwin-clock-nanosleep-fix.patch |  26 ---
 .../gdbm/upstream-lockwait-test-fixes.patch   | 192 ------------------
 .../gd/gdbm/upstream-musl-ssize_t-fix.patch   |  25 ---
 5 files changed, 2 insertions(+), 293 deletions(-)
 delete mode 100644 pkgs/by-name/gd/gdbm/freebsd-patch-src-lock-c.patch
 delete mode 100644 pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch
 delete mode 100644 pkgs/by-name/gd/gdbm/upstream-lockwait-test-fixes.patch
 delete mode 100644 pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch

diff --git a/pkgs/by-name/gd/gdbm/freebsd-patch-src-lock-c.patch b/pkgs/by-name/gd/gdbm/freebsd-patch-src-lock-c.patch
deleted file mode 100644
index 4312cf998d60..000000000000
--- a/pkgs/by-name/gd/gdbm/freebsd-patch-src-lock-c.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-https://github.com/freebsd/freebsd-ports/blob/e198aef78afa4fd78ddc62fb5d0f7caa1b076bb0/databases/gdbm/files/patch-src_lock.c
-
---- a/src/lock.c.orig	2025-03-06 16:24:09 UTC
-+++ b/src/lock.c
-@@ -73,15 +73,10 @@ try_lock_flock (GDBM_FILE dbf, int nb)
-     {
-       return TRY_LOCK_OK;
-     }
--  else if (errno == EWOULDBLOCK)
-+  else if (errno == EWOULDBLOCK || errno == EINTR)
-     {
-       return TRY_LOCK_FAIL;
-     }
--  else if (errno == EINTR)
--    {
--      errno = ETIME;
--      return TRY_LOCK_FAIL;
--    }
- #endif
-   return TRY_LOCK_NEXT;
- }
-@@ -116,7 +111,6 @@ try_lock_lockf (GDBM_FILE dbf, int nb)
-       switch (errno)
- 	{
- 	case EINTR:
--	  errno = ETIME;
- 	case EACCES:
- 	case EAGAIN:
- 	case EDEADLK:
-@@ -162,7 +156,6 @@ try_lock_fcntl (GDBM_FILE dbf, int nb)
-   switch (errno)
-     {
-     case EINTR:
--      errno = ETIME;
-     case EACCES:
-     case EAGAIN:
-     case EDEADLK:
diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index 0e21e7657331..06632840f91b 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchurl,
-  fetchpatch,
   stdenv,
   testers,
   updateAutotoolsGnuConfigScriptsHook,
@@ -9,23 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdbm";
-  version = "1.25";
+  version = "1.26";
 
   src = fetchurl {
     url = "mirror://gnu/gdbm/gdbm-${finalAttrs.version}.tar.gz";
-    hash = "sha256-0C2zxZJu2Hf4gXuBzR+S9T73TKjG21Q/u6AnGzTzk+w=";
+    hash = "sha256-aiRQShTeSnRBA9y5Nr6Xbfb76IzP8mBl5UwcR5RvSl4=";
   };
 
-  patches = [
-    # Remove on next release.
-    ./upstream-darwin-clock-nanosleep-fix.patch
-    ./upstream-lockwait-test-fixes.patch
-    ./upstream-musl-ssize_t-fix.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-    ./freebsd-patch-src-lock-c.patch
-  ];
-
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   hardeningDisable = [ "strictflexarrays3" ];
diff --git a/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch b/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch
deleted file mode 100644
index cbc1045305b7..000000000000
--- a/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From ed0a865345681982ea02c6159c0f3d7702c928a1 Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Thu, 27 Mar 2025 20:29:10 +0200
-Subject: Use nanosleep instead of clock_nanosleep
-
-The latter is not available on macOS
----
- src/lock.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/lock.c b/src/lock.c
-index a43d9c3..cf28478 100644
---- a/src/lock.c
-+++ b/src/lock.c
-@@ -291,7 +291,7 @@ _gdbm_lockwait_retry (GDBM_FILE dbf, struct timespec const *ts,
-       if (timespec_cmp (&ttw, iv) < 0)
- 	break;
-       timespec_sub (&ttw, iv);
--      if (clock_nanosleep (CLOCK_REALTIME, 0, iv, &r))
-+      if (nanosleep (iv, &r))
- 	{
- 	  if (errno == EINTR)
- 	    timespec_add (&ttw, &r);
--- 
-cgit v1.2.3
-
diff --git a/pkgs/by-name/gd/gdbm/upstream-lockwait-test-fixes.patch b/pkgs/by-name/gd/gdbm/upstream-lockwait-test-fixes.patch
deleted file mode 100644
index 1bf42fde28fb..000000000000
--- a/pkgs/by-name/gd/gdbm/upstream-lockwait-test-fixes.patch
+++ /dev/null
@@ -1,192 +0,0 @@
-From 5be83b4c5da7c6a68817908b19f8925af09e9b2c Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Thu, 10 Apr 2025 17:31:56 +0300
-Subject: Fix timeout calculation in lockwait signal test.
-
-* tests/t_lockwait.c (runtest_signal): mark start time right
-after setting alarm, not before it.
----
- tests/t_lockwait.c | 5 ++---
- 1 file changed, 2 insertions(+), 3 deletions(-)
-
-diff --git a/tests/t_lockwait.c b/tests/t_lockwait.c
-index a5e74c8..3547af7 100644
---- a/tests/t_lockwait.c
-+++ b/tests/t_lockwait.c
-@@ -323,9 +323,6 @@ runtest_signal (struct timespec *ts)
-       struct sigaction act;
-       struct timeval now;
- 
--      gettimeofday (&now, NULL);
--      start = tv_to_ms (&now);
--
-       if (pipe (sig_fd))
- 	{
- 	  perror ("pipe");
-@@ -341,6 +338,8 @@ runtest_signal (struct timespec *ts)
- 	  return -1;
- 	}
-       alarm (ts_to_ms (&ts[1]) / MILLI);
-+      gettimeofday (&now, NULL);
-+      start = tv_to_ms (&now);
-     }
- 
-   op.lock_wait = GDBM_LOCKWAIT_SIGNAL;
--- 
-cgit v1.2.3
-
-From 6f165a8e1745dbd9b88f6fb6882dff7997cfdf74 Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Thu, 10 Apr 2025 21:07:41 +0300
-Subject: More fixes to lockwait test
-
-* tests/t_lockwait.c (sighan): Close fd.
-(runtest_signal): compensate for alarm(2) second precision
----
- tests/t_lockwait.c | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/tests/t_lockwait.c b/tests/t_lockwait.c
-index 3547af7..b378819 100644
---- a/tests/t_lockwait.c
-+++ b/tests/t_lockwait.c
-@@ -170,6 +170,7 @@ static void
- sighan (int sig)
- {
-   write (sig_fd[1], &sig, sizeof (sig));
-+  close (sig_fd[1]);
- }
- 
- static int runtest_retry (struct timespec *ts);
-@@ -364,7 +365,8 @@ runtest_signal (struct timespec *ts)
- 
-       pfd.fd = sig_fd[0];
-       pfd.events = POLLIN;
--      switch (poll (&pfd, 1, ts_to_ms (&ts[1]) - tv_to_ms (&now) + start)) {
-+      switch (poll (&pfd, 1,
-+		    ts_to_ms (&ts[1]) - tv_to_ms (&now) + start + MILLI)) {
-       case 1:
- 	break;
- 
--- 
-cgit v1.2.3
-
-From aa9baca52ad155ae501ba586ff7b08f4b08e5434 Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Fri, 11 Apr 2025 07:53:58 +0300
-Subject: Adjust timeouts for setitimer interface in lockwait test.
-
-* tests/t_lockwait.c: Setitimer (at least on some systems) restarts
-the timer set by alarm(2). To calculate the ETA of SIGALRM, call
-alarm after gdbm_open_ext returns.
----
- tests/t_lockwait.c | 66 ++++++++++++++++++++++++++++++++----------------------
- 1 file changed, 39 insertions(+), 27 deletions(-)
-
-diff --git a/tests/t_lockwait.c b/tests/t_lockwait.c
-index b378819..dfae838 100644
---- a/tests/t_lockwait.c
-+++ b/tests/t_lockwait.c
-@@ -322,7 +322,6 @@ runtest_signal (struct timespec *ts)
-   if (!(ts[1].tv_sec == 0 && ts[1].tv_nsec == 0))
-     {
-       struct sigaction act;
--      struct timeval now;
- 
-       if (pipe (sig_fd))
- 	{
-@@ -338,9 +337,6 @@ runtest_signal (struct timespec *ts)
- 	  fprintf (stderr, "%s: sigaction: %s", progname, strerror (errno));
- 	  return -1;
- 	}
--      alarm (ts_to_ms (&ts[1]) / MILLI);
--      gettimeofday (&now, NULL);
--      start = tv_to_ms (&now);
-     }
- 
-   op.lock_wait = GDBM_LOCKWAIT_SIGNAL;
-@@ -354,42 +350,58 @@ runtest_signal (struct timespec *ts)
-     }
-   gdbm_close (dbf);
- 
--  if (start > 0)
-+  if (!(ts[1].tv_sec == 0 && ts[1].tv_nsec == 0))
-     {
-       struct pollfd pfd;
-       struct timeval now;
--      int sig;
-+      int n, t, sig;
- 
--    restart:
-+      alarm (ts_to_ms (&ts[1]) / MILLI);
-       gettimeofday (&now, NULL);
-+      start = tv_to_ms (&now);
- 
-       pfd.fd = sig_fd[0];
-       pfd.events = POLLIN;
--      switch (poll (&pfd, 1,
--		    ts_to_ms (&ts[1]) - tv_to_ms (&now) + start + MILLI)) {
--      case 1:
--	break;
- 
--      case 0:
--	fprintf (stderr, "%s: failed waiting for alarm\n", progname);
--	return 1;
--
--      default:
--	if (errno == EINTR) goto restart;
--	fprintf (stderr, "%s: poll: %s\n", progname, strerror (errno));
--	return 1;
--      }
--
--      if (read (sig_fd[0], &sig, sizeof (sig)) != sizeof (sig))
-+      do
- 	{
--	  fprintf (stderr, "%s: read: %s\n", progname, strerror (errno));
--	  return 1;
-+	  gettimeofday (&now, NULL);
-+	  t = ts_to_ms (&ts[1]) - tv_to_ms (&now) + start + MILLI;
-+	  if (t < 0)
-+	    {
-+	      n = 0;
-+	      break;
-+	    }
- 	}
--      close (sig_fd[0]);
--      if (sig != SIGALRM)
-+      while ((n = poll (&pfd, 1, t)) == -1 && errno == EINTR);
-+
-+      switch (n)
- 	{
--	  fprintf (stderr, "%s: unexpected data read\n", progname);
-+	case 1:
-+	  if (read (sig_fd[0], &sig, sizeof (sig)) != sizeof (sig))
-+	    {
-+	      fprintf (stderr, "%s: read: %s\n", progname, strerror (errno));
-+	      return 1;
-+	    }
-+	  close (sig_fd[0]);
-+	  if (sig != SIGALRM)
-+	    {
-+	      fprintf (stderr, "%s: unexpected data read\n", progname);
-+	      return 1;
-+	    }
-+	  break;
-+
-+	case 0:
-+	  fprintf (stderr, "%s: failed waiting for alarm\n", progname);
- 	  return 1;
-+
-+	default:
-+	  if (errno != EINTR)
-+	    {
-+	      fprintf (stderr, "%s: poll: %s\n",
-+		       progname, strerror (errno));
-+	      return 1;
-+	    }
- 	}
-     }
- 
--- 
-cgit v1.2.3
-
diff --git a/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch b/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch
deleted file mode 100644
index 79f5b3b16eef..000000000000
--- a/pkgs/by-name/gd/gdbm/upstream-musl-ssize_t-fix.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 39ef0347f78ef691c9ad815360198f577043ce4c Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Mon, 24 Mar 2025 07:56:00 +0200
-Subject: Add missing include
-
-* tools/gdbmapp.h: Include sys/types.h
----
- tools/gdbmapp.h | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/tools/gdbmapp.h b/tools/gdbmapp.h
-index 3ea826b..e20253a 100644
---- a/tools/gdbmapp.h
-+++ b/tools/gdbmapp.h
-@@ -16,6 +16,7 @@
- 
- #include <stdlib.h>
- #include <stdarg.h>
-+#include <sys/types.h>
- #include "gettext.h"
- #ifdef HAVE_LOCALE_H
- # include <locale.h>
--- 
-cgit v1.1
-
