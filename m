From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] srelay: 0.4.8 -> 0.4.9
Date: Sun, 18 Oct 2026 23:34:36 +0000
Message-ID: <575793.patch.477e1abe6489@nixpkgs.nixlore.dev>
In-Reply-To: <575793@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793/commits/477e1abe6489fbce759a20f27e54113431cbee91
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 0.4.9 includes "fix CVE-2024-25398" (NVD: denial of service via a
crafted network payload in srelay 0.4.8p3).

arm.patch dropped: upstream configure.ac no longer checks the CPU.

signal-handler.patch dropped: build with -std=gnu17 instead, since upstream
declares its signal handlers with unprototyped function pointers, which
the C23 default rejects.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/sr/srelay/arm.patch            | 12 ------
 pkgs/by-name/sr/srelay/package.nix          | 12 +++---
 pkgs/by-name/sr/srelay/signal-handler.patch | 44 ---------------------
 3 files changed, 5 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/sr/srelay/arm.patch
 delete mode 100644 pkgs/by-name/sr/srelay/signal-handler.patch

diff --git a/pkgs/by-name/sr/srelay/arm.patch b/pkgs/by-name/sr/srelay/arm.patch
deleted file mode 100644
index f56f2c0f2f0a..000000000000
--- a/pkgs/by-name/sr/srelay/arm.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru srelay-0.4.8b4.orig/configure srelay-0.4.8b4/configure
---- srelay-0.4.8b4.orig/configure	2010-12-21 01:11:14.000000000 +1100
-+++ srelay-0.4.8b4/configure	2016-06-22 09:03:42.250000345 +1000
-@@ -1875,7 +1875,7 @@
- 	;;
-   linux*)
- 	case "$host_cpu" in
--	  i*86|mips*|powerpc*|sparc*|x86_64*)
-+	  i*86|mips*|powerpc*|sparc*|x86_64*|arm*)
- 	    OS=LINUX
- 	    cat >>confdefs.h <<\_ACEOF
- #define LINUX 1
diff --git a/pkgs/by-name/sr/srelay/package.nix b/pkgs/by-name/sr/srelay/package.nix
index fe9b983cbd0b..abaad96a81ad 100644
--- a/pkgs/by-name/sr/srelay/package.nix
+++ b/pkgs/by-name/sr/srelay/package.nix
@@ -7,20 +7,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "srelay";
-  version = "0.4.8";
+  version = "0.4.9";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/socks-relay/socks-relay/srelay-${finalAttrs.version}/srelay-${finalAttrs.version}.tar.gz";
-    hash = "sha256-dN/uHSSjl6Jbdcy6qb3jBhqpvGeFkFInzdt5rAoAxuo=";
+    hash = "sha256-nbxbLPpc1Mty2NaECEKZN8gAp809XaNeizFb9phNLtw=";
   };
 
-  patches = [
-    ./arm.patch
-    ./signal-handler.patch
-  ];
-
   buildInputs = [ libxcrypt ];
 
+  # upstream declares signal handlers with unprototyped function pointers, which the C23 default of recent GCC rejects
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   installPhase = "install -D srelay $out/bin/srelay";
 
   meta = {
diff --git a/pkgs/by-name/sr/srelay/signal-handler.patch b/pkgs/by-name/sr/srelay/signal-handler.patch
deleted file mode 100644
index 04a3307d8058..000000000000
--- a/pkgs/by-name/sr/srelay/signal-handler.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-diff --git a/main.c b/main.c
-index 00d1cf3..3526cfd 100644
---- a/main.c
-+++ b/main.c
-@@ -675,7 +675,7 @@ int main(int argc, char **argv)
-     msg_out(warn, "cannot open pidfile %s", pidfile);
-   }
- 
--  setsignal(SIGHUP, reload);
-+  setsignal(SIGHUP, do_sighup);
-   setsignal(SIGINT, SIG_IGN);
-   setsignal(SIGQUIT, SIG_IGN);
-   setsignal(SIGILL, SIG_IGN);
-@@ -690,7 +690,7 @@ int main(int argc, char **argv)
-   setsignal(SIGSYS, SIG_IGN);
-   setsignal(SIGPIPE, SIG_IGN);
-   setsignal(SIGALRM, SIG_IGN);
--  setsignal(SIGTERM, cleanup);
-+  setsignal(SIGTERM, do_sigterm);
-   setsignal(SIGUSR1, SIG_IGN);
-   setsignal(SIGUSR2, SIG_IGN);
- #ifdef SIGPOLL
-@@ -737,7 +737,7 @@ int main(int argc, char **argv)
-     }
-   } else {
- #endif
--    setsignal(SIGCHLD, reapchild);
-+    setsignal(SIGCHLD, do_sigchld);
-     setregid(-1, PROCGID);
-     setreuid(-1, PROCUID);
-     msg_out(norm, "Starting: MAX_CH(%d)", max_child);
-diff --git a/srelay.h b/srelay.h
-index 3e4d5e7..35010f0 100644
---- a/srelay.h
-+++ b/srelay.h
-@@ -366,7 +366,7 @@ struct user_pass {
- };
- 
- #ifndef SIGFUNC_DEFINED
--typedef void            (*sigfunc_t)();
-+typedef void            (*sigfunc_t)(int);
- #endif
- 
- #ifndef MAX
