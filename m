From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] gccNGPackages.libgfortran: Fix patch conflict with `system-libbacktrace`
Date: Thu, 13 Aug 2026 01:39:28 +0000
Message-ID: <552087.patch.5acbc090bbdf@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087/commits/5acbc090bbdf262b0a0be6d580840483ade0705c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`force-regular-dirs.patch` and `system-libbacktrace.patch` both rewrite
the same region of `libgfortran/Makefile.am`, and applied in that order
the second one fails:

    patching file libgfortran/Makefile.am
    Hunk #1 FAILED at 48.

`force-regular-dirs.patch` turns `toolexeclib_LTLIBRARIES` into
`lib_LTLIBRARIES`, and that line is *context* for the hunk that swaps
`../libbacktrace/libbacktrace.la` for `$(LIBBACKTRACE_LIB)` just below
it. So the hunk can never apply afterwards.

Apply `system-libbacktrace.patch` first and rebase ours onto the result,
rather than the other way around: that one is the version posted to
gcc-patches and is best kept as posted, while this one is ours to move.
The rebased patch makes exactly the same edits -- only context lines and
offsets change.

This was latent rather than new: nothing rebuilt `libgfortran` from
source until the `gcc` changes on this branch forced it to.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../gcc/ng/15/libgfortran/force-regular-dirs.patch    | 11 ++++++-----
 .../compilers/gcc/ng/common/libgfortran/default.nix   |  7 +++++--
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/15/libgfortran/force-regular-dirs.patch b/pkgs/development/compilers/gcc/ng/15/libgfortran/force-regular-dirs.patch
index fc7b69ea6e6e..4c159d7b3f90 100644
--- a/pkgs/development/compilers/gcc/ng/15/libgfortran/force-regular-dirs.patch
+++ b/pkgs/development/compilers/gcc/ng/15/libgfortran/force-regular-dirs.patch
@@ -8,10 +8,9 @@ Subject: [PATCH] libgfortran: Force regular include/lib dir
  1 file changed, 5 insertions(+), 8 deletions(-)
 
 diff --git a/libgfortran/Makefile.am b/libgfortran/Makefile.am
-index 21b35c76a06..3d38cde5b42 100644
 --- a/libgfortran/Makefile.am
 +++ b/libgfortran/Makefile.am
-@@ -42,14 +42,13 @@ extra_darwin_ldflags_libgfortran += -Wc,-nodefaultrpaths
+@@ -42,8 +42,7 @@
  extra_darwin_ldflags_libgfortran += -Wl,-rpath,@loader_path
  endif
  
@@ -21,6 +20,9 @@ index 21b35c76a06..3d38cde5b42 100644
  
  LTLDFLAGS = $(shell $(SHELL) $(top_srcdir)/../libtool-ldflags $(LDFLAGS)) \
  	    $(lt_host_flags)
+@@ -58,8 +57,8 @@
+ 	      -I../libbacktrace
+ endif
  
 -toolexeclib_LTLIBRARIES = libgfortran.la
 -toolexeclib_DATA = libgfortran.spec
@@ -28,8 +30,8 @@ index 21b35c76a06..3d38cde5b42 100644
 +toolexeclib_DATA = libgfortran.spec # needs "exec" in name
  libgfortran_la_LINK = $(LINK) $(libgfortran_la_LDFLAGS)
  libgfortran_la_LDFLAGS = -version-info `grep -v '^\#' $(srcdir)/libtool-version` \
- 	$(LTLDFLAGS) $(LIBQUADLIB) ../libbacktrace/libbacktrace.la \
-@@ -58,16 +57,14 @@ libgfortran_la_LDFLAGS = -version-info `grep -v '^\#' $(srcdir)/libtool-version`
+ 	$(LTLDFLAGS) $(LIBQUADLIB) $(LIBBACKTRACE_LIB) \
+@@ -68,16 +67,14 @@
  	$(version_arg) -Wc,-shared-libgcc
  libgfortran_la_DEPENDENCIES = $(version_dep) libgfortran.spec $(LIBQUADLIB_DEP)
  
@@ -50,4 +52,3 @@ index 21b35c76a06..3d38cde5b42 100644
  ## io.h conflicts with a system header on some platforms, so
 -- 
 2.47.2
-
diff --git a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
index e18e9ef0c3e0..7d78cf2eb1a1 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgfortran/default.nix
@@ -37,8 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    (getVersionFile "libgfortran/force-regular-dirs.patch")
-
     # From the posting to gcc-patches, which covers every component that links
     # libbacktrace. Take only this component's non-generated files: the
     # generated ones are rebuilt by `autoreconfHook269` below, against a GCC
@@ -53,6 +51,11 @@ stdenv.mkDerivation (finalAttrs: {
       ];
       hash = "sha256-QB+Wto9V1XXYhUhUSeP7Mxoj/iZQdMOT+7aSWyHjXX0=";
     })
+
+    # Applied after `system-libbacktrace.patch` above: both rewrite the same
+    # region of `libgfortran/Makefile.am`, and this one is ours to rebase --
+    # the other is the version posted upstream, kept as posted.
+    (getVersionFile "libgfortran/force-regular-dirs.patch")
   ];
 
   autoreconfFlags = "--install --force --verbose . libgfortran";
