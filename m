From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnugrep: disable test-nl_langinfo-mt on darwin
Date: Mon, 17 Nov 2025 02:21:40 +0000
Message-ID: <462444.patch.7074211080ba@nixpkgs.nixlore.dev>
In-Reply-To: <462444@nixpkgs.nixlore.dev>
References: <462444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462444/commits/7074211080ba9ea59414b87c92093657e5a4a077
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's testing non-POSIX compliant (thread safe) behavior of `nl_langinfo`
that is no longer implemented on macOS 26.x+.
---
 .../darwin-disable-test-nl_langinfo-mt.patch       | 12 ++++++++++++
 pkgs/tools/text/gnugrep/default.nix                | 14 ++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/tools/text/gnugrep/darwin-disable-test-nl_langinfo-mt.patch

diff --git a/pkgs/tools/text/gnugrep/darwin-disable-test-nl_langinfo-mt.patch b/pkgs/tools/text/gnugrep/darwin-disable-test-nl_langinfo-mt.patch
new file mode 100644
index 000000000000..7abd4a964fe7
--- /dev/null
+++ b/pkgs/tools/text/gnugrep/darwin-disable-test-nl_langinfo-mt.patch
@@ -0,0 +1,12 @@
+diff -urN grep-3.12.orig/gnulib-tests/Makefile.in grep-3.12/gnulib-tests/Makefile.in
+--- grep-3.12.orig/gnulib-tests/Makefile.in	2025-11-16 21:11:03.803988000 -0500
++++ grep-3.12/gnulib-tests/Makefile.in	2025-11-16 21:12:37.850272926 -0500
+@@ -185,7 +185,7 @@
+ 	test-mcel-5.sh test-memchr$(EXEEXT) test-memchr2$(EXEEXT) \
+ 	test-memrchr$(EXEEXT) test-nanosleep$(EXEEXT) \
+ 	test-netinet_in-h$(EXEEXT) test-nl_langinfo1.sh \
+-	test-nl_langinfo2.sh test-nl_langinfo-mt$(EXEEXT) \
++	test-nl_langinfo2.sh \
+ 	test-nullptr$(EXEEXT) test-once1$(EXEEXT) test-once2$(EXEEXT) \
+ 	test-open$(EXEEXT) test-openat-safer$(EXEEXT) \
+ 	test-openat$(EXEEXT) test-pathmax$(EXEEXT) test-perror.sh \
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index aab61444b524..55a716b0f66c 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -33,6 +33,20 @@ stdenv.mkDerivation {
     # https://lists.gnu.org/archive/html/bug-gnulib/2025-07/msg00021.html
     # Multiple upstream commits squashed with adjustments, see header
     ./gnulib-float-h-tests-port-to-C23-PowerPC-GCC.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # nl_langinfo is no longer thread safe on macOS 26.x+. (POSIX doesn't require it.)
+    #
+    # gnulib worked around the issue for macOS in:
+    # https://github.com/coreutils/gnulib/commit/8ebd5a9aa7e24dce4ac2fd4f5074b43b00759d54
+    #
+    # We do not need to backport the gnulib fix for GNU grep because GNU grep
+    # is not multi-threaded. See: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=20768
+    # Instead, we simply disable the relevant test that fails due to the issue.
+    #
+    # We can re-enable the test case once GNU grep updates their gnulib submodule to
+    # include the above commit.
+    ./darwin-disable-test-nl_langinfo-mt.patch
   ];
 
   # Some gnulib tests fail
