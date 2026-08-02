From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailutils: fix build with libtool 2.6.2
Date: Sun, 02 Aug 2026 10:15:20 +0000
Message-ID: <548382.patch.6f01de0cfe9b@nixpkgs.nixlore.dev>
In-Reply-To: <548382@nixpkgs.nixlore.dev>
References: <548382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548382/commits/6f01de0cfe9b170f415b2552fd2902891868e28c
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-linking-with-libtool-2.6.2.patch      | 24 +++++++++++++++++++
 pkgs/by-name/ma/mailutils/package.nix         |  3 +++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ma/mailutils/fix-linking-with-libtool-2.6.2.patch

diff --git a/pkgs/by-name/ma/mailutils/fix-linking-with-libtool-2.6.2.patch b/pkgs/by-name/ma/mailutils/fix-linking-with-libtool-2.6.2.patch
new file mode 100644
index 000000000000..eccca933f89d
--- /dev/null
+++ b/pkgs/by-name/ma/mailutils/fix-linking-with-libtool-2.6.2.patch
@@ -0,0 +1,24 @@
+diff --git a/libmu_sieve/extensions/Makefile.am b/libmu_sieve/extensions/Makefile.am
+--- a/libmu_sieve/extensions/Makefile.am
++++ b/libmu_sieve/extensions/Makefile.am
+@@ -25,7 +25,7 @@ mod_LTLIBRARIES =\
+  vacation.la
+ AM_CPPFLAGS = $(MU_APP_COMMON_INCLUDES)
+ AM_LDFLAGS = -module -avoid-version -no-undefined -rpath '$(moddir)'
+-LIBS = ../libmu_sieve.la
++LIBS = ../libmu_sieve.la $(MU_LIB_MAILUTILS)
+ 
+ if MU_COND_DBM
+   mod_LTLIBRARIES += uidnew.la
+diff --git a/examples/Makefile.am b/examples/Makefile.am
+--- a/examples/Makefile.am
++++ b/examples/Makefile.am
+@@ -60,7 +60,7 @@ LDADD = \
+  $(MU_COMMON_LIBRARIES)
+ 
+ numaddr_la_SOURCES = numaddr.c
+-numaddr_la_LIBADD = $(MU_LIB_SIEVE)
++numaddr_la_LIBADD = $(MU_LIB_SIEVE) $(MU_LIB_MAILUTILS)
+ numaddr_la_LDFLAGS = -module -avoid-version -no-undefined -rpath '$(moddir)'
+ 
+ msg_send_LDADD =\
diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 493c25cf05b0..a25e02f06646 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -75,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./fix-build-mb-len-max.patch
+    # Fix linking loadable modules with Libtool 2.6.2
+    # https://savannah.gnu.org/bugs/?68588
+    ./fix-linking-with-libtool-2.6.2.patch
     ./path-to-cat.patch
     # Fix cross-compilation
     # https://lists.gnu.org/archive/html/bug-mailutils/2020-11/msg00038.html
