From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] direvent: Fix on Darwin
Date: Sat, 23 May 2026 21:34:12 +0000
Message-ID: <523471.patch.2993c6d9a381@nixpkgs.nixlore.dev>
In-Reply-To: <523471@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471/commits/2993c6d9a381ae81363f2d9ec883870d6a600fa0
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two issues:

The first problem is that there is an implicit definition of a function
which is by default an error with the compiler that is used on Darwin.

There is an upstream submitted patch
(https://puszcza.gnu.org.ua/bugs/?256) to fix this issue, but its from
2015 and thus doesn't seem likely to be applied anytime soon. Since its
just a comment, we can't retrieve it with fetchpatch or similar. The
patch is very simple and so we can vendor it here.

The second problem is that the 5.5 release of direvent uses
clock_nanosleep which is only available on Linux. There is an upstream
fix for that issue which is in git but not a released version - so, we
can pick that up. Unfortunately, it appears that we have to vendor this
patch since attempts to use fetchpatch to get it from the source
(https://git.gnu.org.ua/direvent.git/patch/?id=f6042ca2e240a27a20e405de49755f350ca95e7b)
failed due to bot protection functionality on that site.
---
 pkgs/by-name/di/direvent/fix-darwin.patch     | 12 +++
 pkgs/by-name/di/direvent/package.nix          | 12 +++
 ...eep-if-clock-nanosleep-not-available.patch | 89 +++++++++++++++++++
 3 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/di/direvent/fix-darwin.patch
 create mode 100644 pkgs/by-name/di/direvent/use-nonosleep-if-clock-nanosleep-not-available.patch

diff --git a/pkgs/by-name/di/direvent/fix-darwin.patch b/pkgs/by-name/di/direvent/fix-darwin.patch
new file mode 100644
index 000000000000..69ff95cddb04
--- /dev/null
+++ b/pkgs/by-name/di/direvent/fix-darwin.patch
@@ -0,0 +1,12 @@
+diff --git i/src/direvent.h w/src/direvent.h
+index 18ab4c8..3c49500 100644
+--- i/src/direvent.h
++++ w/src/direvent.h
+@@ -313,6 +313,7 @@ int sigv_set_all(void (*handler)(int), int sigc, int *sigv,
+ 		 struct sigaction *retsa);
+ int sigv_set_tab(int sigc, struct sigtab *sigtab, struct sigaction *retsa);
+ int sigv_set_action_tab(int sigc, struct sigtab *sigtab, struct sigaction *sa);
++int sigv_restore_tab(int sigc, struct sigtab *sigtab, struct sigaction *sa);
+ 
+ struct grecs_locus;
+ int filpatlist_add(filpatlist_t *fptr, char const *arg,
diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
index f500c4d1e4fb..c7ad63aa944e 100644
--- a/pkgs/by-name/di/direvent/package.nix
+++ b/pkgs/by-name/di/direvent/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-DhbAtLPm92c+m08x2BqwEjatIvg1OFEvOy9Y+flv3Lc=";
   };
 
+  patches = [
+    ./fix-darwin.patch
+    ./use-nonosleep-if-clock-nanosleep-not-available.patch
+  ];
+
+  nativeBuildInputs = [
+    # The nanosleep patch about modifies configure.ac so we use autoreconfHook.
+    # We should be able to remove this when we drop the nanosleep patch.
+    autoreconfHook
+  ];
+
   meta = {
     description = "Directory event monitoring daemon";
     mainProgram = "direvent";
diff --git a/pkgs/by-name/di/direvent/use-nonosleep-if-clock-nanosleep-not-available.patch b/pkgs/by-name/di/direvent/use-nonosleep-if-clock-nanosleep-not-available.patch
new file mode 100644
index 000000000000..9002a6026394
--- /dev/null
+++ b/pkgs/by-name/di/direvent/use-nonosleep-if-clock-nanosleep-not-available.patch
@@ -0,0 +1,89 @@
+commit f6042ca2e240a27a20e405de49755f350ca95e7b
+Author: Sergey Poznyakoff <gray@gnu.org>
+Date:   Sat Jul 25 22:15:56 2026 +0300
+
+    Use nanosleep on systems lacking clock_nanosleep.
+    
+    * configure.ac: Check for clock_nanosleep.
+    * src/progman.c (abswait): New function.
+    (process_drain): Use it to wait till the specified absolute timestamp.
+
+diff --git a/configure.ac b/configure.ac
+index 336aa2a..a4fcedc 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -41,7 +41,7 @@ AC_CHECK_HEADERS([sys/inotify.h sys/event.h])
+ # Checks for typedefs, structures, and compiler characteristics.
+ 
+ # Checks for library functions.
+-AC_CHECK_FUNCS([inotify_init kqueue rfork getgrouplist])
++AC_CHECK_FUNCS([inotify_init kqueue rfork getgrouplist clock_nanosleep])
+ 
+ if test "$ac_cv_header_sys_inotify_h/$ac_cv_func_inotify_init" = yes/yes; then
+   iface=inotify
+diff --git a/src/progman.c b/src/progman.c
+index 86c3edf..743b97f 100644
+--- a/src/progman.c
++++ b/src/progman.c
+@@ -244,12 +244,40 @@ timespec_add(struct timespec *a, struct timespec *b)
+ 	}
+ }
+ 
++static inline void
++timespec_sub(struct timespec *a, struct timespec const *b)
++{
++	struct timespec d;
++
++	a->tv_sec -= b->tv_sec;
++	a->tv_nsec -= b->tv_nsec;
++	if (a->tv_nsec < 0) {
++		--a->tv_sec;
++		a->tv_nsec += NANOSEC;
++	}
++}
++
++static int
++abswait(struct timespec const *ts)
++{
++#if HAVE_CLOCK_NANOSLEEP
++	return clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, ts, NULL);
++#else
++	struct timespec now, t = *ts;
++	clock_gettime(CLOCK_MONOTONIC, &now);
++	timespec_sub(&t, &now);
++	if (t.tv_sec < 0)
++		return 0;
++	return nanosleep(&t, NULL);
++#endif
++}
++
+ void
+ process_drain(void)
+ {
+ 	struct process *p;
+ 	struct timespec ts;
+-	
++
+ 	/* Send all processes the TERM signal. */
+ 	for (p = proc_list; p; p = p->next) {
+ 		if (p->type == PROC_HANDLER)
+@@ -257,15 +285,13 @@ process_drain(void)
+ 	}
+ 	/* Wait for all processes to terminate. */
+ 	diag(LOG_INFO, _("waiting for processes to terminate"));
+-		     
++
+ 	clock_gettime (CLOCK_MONOTONIC, &ts);
+ 	timespec_add (&ts, &shutdown_timeout);
+-	
+-	do {		
+-		process_cleanup(1);
+-	} while (proc_list &&
+-		 clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL));
+ 
++	do {
++		process_cleanup(1);
++	} while (proc_list && abswait(&ts));
+ 
+ 	if (proc_list) {
+ 		diag(LOG_INFO,
