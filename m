From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell.compiler.microhs: find the path of mhs on FreeBSD
Date: Tue, 08 Dec 2026 20:11:00 +0000
Message-ID: <599558.patch.645158b49de3@nixpkgs.nixlore.dev>
In-Reply-To: <599558@nixpkgs.nixlore.dev>
References: <599558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599558/commits/645158b49de33e936fb7505ea6f1e57e21a67fff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/compilers/microhs/common.nix |  1 +
 .../patches/freebsd-executable-path.patch     | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/compilers/microhs/patches/freebsd-executable-path.patch

diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
index d8f6b9041df6..6218c0be3fe1 100644
--- a/pkgs/development/compilers/microhs/common.nix
+++ b/pkgs/development/compilers/microhs/common.nix
@@ -30,6 +30,7 @@ let
     patches = [
       ./patches/hugs.patch
       ./patches/hugs-viewpatterns.patch
+      ./patches/freebsd-executable-path.patch
     ];
 
     # The source contains pre-compiled files
diff --git a/pkgs/development/compilers/microhs/patches/freebsd-executable-path.patch b/pkgs/development/compilers/microhs/patches/freebsd-executable-path.patch
new file mode 100644
index 000000000000..a40209e40216
--- /dev/null
+++ b/pkgs/development/compilers/microhs/patches/freebsd-executable-path.patch
@@ -0,0 +1,32 @@
+The path of the running executable on FreeBSD, where get_executable_path()
+returned NULL.  mhs then fell back to argv[0] and, started through the bin/mhs
+symlink of an installation, looked for its libraries next to the symlink
+instead of next to the program.
+
+--- a/src/runtime/unix/extra.c
++++ b/src/runtime/unix/extra.c
+@@ -279,6 +279,9 @@
+ #elif defined(__APPLE__) && defined(__MACH__)
+ #include <mach-o/dyld.h>
+ #include <limits.h>
++#elif defined(__FreeBSD__)
++#include <sys/auxv.h>
++#include <limits.h>
+ #endif
+ 
+ /* Return path to executable as a null-terminated UTF-8 string. */
+@@ -303,6 +306,14 @@
+     free(buf);
+     return NULL;
+ 
++#elif defined(__FreeBSD__)
++    /* The path the program was started by, which the kernel passes in the
++       auxiliary vector, as it does for the run-time linker's $ORIGIN */
++    char buf[PATH_MAX];
++    if (elf_aux_info(AT_EXECPATH, buf, sizeof buf) != 0)
++      return NULL;
++    return realpath(buf, NULL);
++
+ #else  /* Unsupported */
+     return NULL;
+ #endif
