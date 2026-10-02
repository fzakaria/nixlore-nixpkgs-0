From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbsd: fix explicit_bzero test on musl
Date: Fri, 02 Oct 2026 16:58:42 +0000
Message-ID: <569508.patch.3b649163d337@nixpkgs.nixlore.dev>
In-Reply-To: <569508@nixpkgs.nixlore.dev>
References: <569508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569508/commits/3b649163d3373016b3c7db35b70b0c6cee355838
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the runtime-recommended signal stack size when available. This avoids rejecting the alternate stack when musl's fixed SIGSTKSZ is smaller than the kernel's minimum.

Assisted-by: TraeCode / GPT-5
---
 pkgs/by-name/li/libbsd/package.nix            |  2 ++
 .../use-runtime-signal-stack-size.patch       | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/li/libbsd/use-runtime-signal-stack-size.patch

diff --git a/pkgs/by-name/li/libbsd/package.nix b/pkgs/by-name/li/libbsd/package.nix
index e4e7af96ce99..edf858cddf20 100644
--- a/pkgs/by-name/li/libbsd/package.nix
+++ b/pkgs/by-name/li/libbsd/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     # `strtonum(3)` is not available on our default SDK version.
     # https://gitlab.freedesktop.org/libbsd/libbsd/-/issues/30
     ./darwin-enable-strtonum.patch
+    # musl's fixed SIGSTKSZ can be smaller than the kernel's runtime minimum.
+    ./use-runtime-signal-stack-size.patch
   ];
 
   passthru.updateScript = gitUpdater {
diff --git a/pkgs/by-name/li/libbsd/use-runtime-signal-stack-size.patch b/pkgs/by-name/li/libbsd/use-runtime-signal-stack-size.patch
new file mode 100644
index 000000000000..130f62431187
--- /dev/null
+++ b/pkgs/by-name/li/libbsd/use-runtime-signal-stack-size.patch
@@ -0,0 +1,22 @@
+diff --git a/test/explicit_bzero.c b/test/explicit_bzero.c
+--- a/test/explicit_bzero.c
++++ b/test/explicit_bzero.c
+@@ -50,11 +50,16 @@ enum {
+ };
+ 
+ /*
+- * As of glibc 2.34, when _GNU_SOURCE is defined, SIGSTKSZ is no longer
+- * constant on Linux. SIGSTKSZ is redefined to sysconf (_SC_SIGSTKSZ).
++ * Prefer the runtime-recommended signal stack size when available. Some
++ * libc implementations define SIGSTKSZ as a fixed value smaller than the
++ * kernel minimum on CPUs with large signal frames.
+  */
+ static char *altstack;
++#ifdef _SC_SIGSTKSZ
++#define ALTSTACK_SIZE (sysconf(_SC_SIGSTKSZ) + SECRETBYTES)
++#else
+ #define ALTSTACK_SIZE (SIGSTKSZ + SECRETBYTES)
++#endif
+ 
+ static void
+ setup_stack(void)
