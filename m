From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnumake: migrate to by-name
Date: Sat, 11 Apr 2026 20:48:37 +0000
Message-ID: <509079.patch.a0312a1b4cda@nixpkgs.nixlore.dev>
In-Reply-To: <509079@nixpkgs.nixlore.dev>
References: <509079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509079/commits/a0312a1b4cdaf5eac0f5c82ff0b9a0ce1a43d8e5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnumake/package.nix           | 106 ++++++++++++++++++
 .../patches/0001-No-impure-bin-sh.patch       |  48 ++++++++
 .../patches/0002-Remove-impure-dirs.patch     |  44 ++++++++
 ...ch-for-a-C-compiler-and-set-MAKE_CXX.patch |  83 ++++++++++++++
 ...004-Fix-signatures-for-getenv-getopt.patch |  50 +++++++++
 ...005-Fix-signatures-for-getenv-getopt.patch |  34 ++++++
 .../tools/build-managers/gnumake/default.nix  | 106 ------------------
 .../patches/0001-No-impure-bin-sh.patch       |  48 --------
 .../patches/0002-Remove-impure-dirs.patch     |  44 --------
 ...ch-for-a-C-compiler-and-set-MAKE_CXX.patch |  83 --------------
 ...004-Fix-signatures-for-getenv-getopt.patch |  50 ---------
 ...005-Fix-signatures-for-getenv-getopt.patch |  34 ------
 pkgs/top-level/all-packages.nix               |   2 -
 13 files changed, 365 insertions(+), 367 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnumake/package.nix
 create mode 100644 pkgs/by-name/gn/gnumake/patches/0001-No-impure-bin-sh.patch
 create mode 100644 pkgs/by-name/gn/gnumake/patches/0002-Remove-impure-dirs.patch
 create mode 100644 pkgs/by-name/gn/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
 create mode 100644 pkgs/by-name/gn/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
 create mode 100644 pkgs/by-name/gn/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
 delete mode 100644 pkgs/development/tools/build-managers/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch

diff --git a/pkgs/by-name/gn/gnumake/package.nix b/pkgs/by-name/gn/gnumake/package.nix
new file mode 100644
index 000000000000..65d53dd648d9
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  gettext,
+  gnumake,
+  guile,
+  guileSupport ? false,
+  # avoid guile depend on bootstrap to prevent dependency cycles
+  inBootstrap ? false,
+  pkg-config,
+  texinfo,
+  versionCheckHook,
+}:
+
+let
+  guileEnabled = guileSupport && !inBootstrap;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnumake";
+  version = "4.4.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/make/make-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-3Rb7HWe/q3mnL16DkHNcSePo5wtJRaFasfgd23hlj7M=";
+  };
+
+  # To update patches:
+  #  $ version=4.4.1
+  #  $ git clone https://git.savannah.gnu.org/git/make.git
+  #  $ cd make && git checkout -b nixpkgs $version
+  #  $ git am --directory=../patches
+  #  $ # make changes, resolve conflicts, etc.
+  #  $ git format-patch --output-directory ../patches --diff-algorithm=histogram $version
+  #
+  # TODO: stdenv’s setup.sh should be aware of patch directories. It’s very
+  # convenient to keep them in a separate directory but we can defer listing the
+  # directory until derivation realization to avoid unnecessary Nix evaluations.
+  patches = lib.filesystem.listFilesRecursive ./patches;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ]
+  ++ lib.optionals (!inBootstrap) [ texinfo ];
+
+  buildInputs =
+    lib.optionals guileEnabled [ guile ]
+    # gettext gets pulled in via autoreconfHook because strictDeps is not set,
+    # and is linked against. Without this, it doesn't end up in HOST_PATH.
+    # TODO: enable strictDeps, and either make this dependency explicit, or remove it
+    ++ lib.optional stdenv.isCygwin gettext;
+
+  configureFlags =
+    lib.optional guileEnabled "--with-guile"
+    # fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
+    ++ lib.optional stdenv.hostPlatform.isCygwin "CFLAGS=-std=gnu17";
+
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ]
+  ++ lib.optionals (!inBootstrap) [ "doc" ];
+
+  postBuild = lib.optionalString (!inBootstrap) ''
+    makeinfo --html --no-split doc/make.texi
+  '';
+
+  postInstall = lib.optionalString (!inBootstrap) ''
+    install -Dm644 make.html \
+      --target-directory="$doc"/share/doc/"$pname"-"$version"
+  '';
+
+  separateDebugInfo = true;
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests = {
+    # make sure that the override doesn't break bootstrapping
+    gnumakeWithGuile = gnumake.override { guileSupport = true; };
+  };
+
+  meta = {
+    description = "Tool to control the generation of non-source files from sources";
+    longDescription = ''
+      Make is a tool which controls the generation of executables and
+      other non-source files of a program from the program's source
+      files.
+
+      Make gets its knowledge of how to build your program from a file
+      called the makefile, which lists each of the non-source files
+      and how to compute it from other files.  When you write a
+      program, you should write a makefile for it, so that it is
+      possible to use Make to build and install the program.
+    '';
+    homepage = "https://www.gnu.org/software/make/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "make";
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/gn/gnumake/patches/0001-No-impure-bin-sh.patch b/pkgs/by-name/gn/gnumake/patches/0001-No-impure-bin-sh.patch
new file mode 100644
index 000000000000..cd30fd38be02
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/patches/0001-No-impure-bin-sh.patch
@@ -0,0 +1,48 @@
+From 532276a537fbfc08c946c9f808f1b0bb54e16523 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Sat, 24 Apr 2021 10:11:40 +0200
+Subject: [PATCH 1/5] No impure bin sh
+
+default_shell is used to populuate default shell used to execute jobs.
+Unless SHELL is set to a different value this would be /bin/sh.
+Our stdenv provides sh in form of bash anyway. Having this value not
+hard-coded has some advantages:
+
+- It would ensure that on all systems it uses sh from its PATH rather
+  than /bin/sh, which helps as different systems might have different
+  shells there (bash vs. dash)
+- In the past I had issues with LD_PRELOAD with BEAR, where /bin/sh
+  used a different glibc than BEAR which came from my development shell.
+
+Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
+---
+ src/job.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/src/job.c b/src/job.c
+index ea885614..1f26e0e8 100644
+--- a/src/job.c
++++ b/src/job.c
+@@ -76,7 +76,7 @@ char * vms_strsignal (int status);
+ 
+ #else
+ 
+-const char *default_shell = "/bin/sh";
++const char *default_shell = "sh";
+ int batch_mode_shell = 0;
+ 
+ #endif
+@@ -2470,8 +2470,8 @@ child_execute_job (struct childbase *child, int good_stdin, char **argv)
+       nargv[1] = cmd;
+       memcpy (&nargv[2], &argv[1], sizeof (char *) * l);
+ 
+-      while ((r = posix_spawn (&pid, nargv[0], &fa, &attr, nargv,
+-                               child->environment)) == EINTR)
++      while ((r = posix_spawnp (&pid, nargv[0], &fa, &attr, nargv,
++                                child->environment)) == EINTR)
+         ;
+ 
+       free (nargv);
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/gn/gnumake/patches/0002-Remove-impure-dirs.patch b/pkgs/by-name/gn/gnumake/patches/0002-Remove-impure-dirs.patch
new file mode 100644
index 000000000000..49f6e3543e7a
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/patches/0002-Remove-impure-dirs.patch
@@ -0,0 +1,44 @@
+From 99dcf18f8c66c25e17e0b84c005b03000312eb8f Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Sat, 24 Apr 2021 10:20:16 +0200
+Subject: [PATCH 2/5] Remove impure dirs
+
+Purity: don't look for library dependencies (of the form `-lfoo') in
+/lib and /usr/lib. It's a stupid feature anyway. Likewise, when
+searching for included Makefiles, don't look in /usr/include and
+friends.
+---
+ src/read.c   | 3 ---
+ src/remake.c | 2 --
+ 2 files changed, 5 deletions(-)
+
+diff --git a/src/read.c b/src/read.c
+index b0fc1e1f..d6b41c17 100644
+--- a/src/read.c
++++ b/src/read.c
+@@ -111,9 +111,6 @@ static const char *default_include_directories[] =
+     INCLUDEDIR,
+ #endif
+ #ifndef _AMIGA
+-    "/usr/gnu/include",
+-    "/usr/local/include",
+-    "/usr/include",
+ #endif
+     0
+   };
+diff --git a/src/remake.c b/src/remake.c
+index fe67ab28..1b76560c 100644
+--- a/src/remake.c
++++ b/src/remake.c
+@@ -1690,8 +1690,6 @@ library_search (const char *lib, FILE_TIMESTAMP *mtime_ptr)
+   static const char *dirs[] =
+     {
+ #ifndef _AMIGA
+-      "/lib",
+-      "/usr/lib",
+ #endif
+ #if defined(WINDOWS32) && !defined(LIBDIR)
+ /*
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/gn/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch b/pkgs/by-name/gn/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
new file mode 100644
index 000000000000..a48b6192d2b1
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
@@ -0,0 +1,83 @@
+From e63470a43889be3f61c71ca31e57b4e3c3da5961 Mon Sep 17 00:00:00 2001
+From: Ivan Trubach <mr.trubach@icloud.com>
+Date: Sat, 17 Aug 2024 22:35:03 +0300
+Subject: [PATCH 3/5] Do not search for a C++ compiler and set MAKE_CXX
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Removes unnecessary reference to C++ compiler if CXX is set to an
+absolute path. If CXX is not an absolute path, we avoid defaulting CXX
+to a compiler name that was used to build the package.
+
+Context: GNU Make defines default values for CC, CXX and other
+environment variables. For CXX, it usually defaults to g++, however,
+FreeBSD and OpenBSD no longer ship GCC as a system compiler (and use
+Clang instead). For C compiler, POSIX standardizes the name to be "cc",
+but there is no such standard for C++ compiler name. As a fix, GNU Make
+uses CXX set for build as a default (via MAKE_CXX preprocessor macro in
+the source code).
+
+We revert the change that added this behavior and set the default to c++
+or g++ that does not depend on the build platform.
+
+In stdenv, CXX environment variable is always defined and overrides the
+default value.
+
+References:
+ • https://savannah.gnu.org/bugs/?63668
+ • https://git.savannah.gnu.org/cgit/make.git/commit/?id=ffa28f3914ff402b3915f75e4fed86ac6fb1449d
+---
+ configure.ac  |  2 --
+ src/default.c | 19 ++++++-------------
+ 2 files changed, 6 insertions(+), 15 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index cd785754..41a65307 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -37,8 +37,6 @@ AM_INIT_AUTOMAKE([1.16.1 foreign -Werror -Wall])
+ # Checks for programs.
+ AC_USE_SYSTEM_EXTENSIONS
+ AC_PROG_CC
+-AC_PROG_CXX
+-AC_DEFINE_UNQUOTED(MAKE_CXX, ["$CXX"], [Default C++ compiler.])
+ 
+ # Configure gnulib
+ gl_EARLY
+diff --git a/src/default.c b/src/default.c
+index e396269b..78ba402f 100644
+--- a/src/default.c
++++ b/src/default.c
+@@ -528,22 +528,15 @@ static const char *default_variables[] =
+ #ifdef GCC_IS_NATIVE
+     "CC", "gcc",
+     "OBJC", "gcc",
++# ifdef __MSDOS__
++    "CXX", "gpp",       /* g++ is an invalid name on MSDOS */
++# else
++    "CXX", "g++",
++# endif /* __MSDOS__ */
+ #else
+     "CC", "cc",
+     "OBJC", "cc",
+-#endif
+-#ifdef MAKE_CXX
+-    "CXX", MAKE_CXX,
+-#else
+-# ifdef GCC_IS_NATIVE
+-#  ifdef __MSDOS__
+-    "CXX", "gpp",       /* g++ is an invalid name on MSDOS */
+-#  else
+-    "CXX", "gcc",
+-#  endif /* __MSDOS__ */
+-# else
+-    "CXX", "g++",
+-# endif
++    "CXX", "c++",
+ #endif
+     /* This expands to $(CO) $(COFLAGS) $< $@ if $@ does not exist,
+        and to the empty string if $@ does exist.  */
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/gn/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch b/pkgs/by-name/gn/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
new file mode 100644
index 000000000000..f37b7a49e341
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
@@ -0,0 +1,50 @@
+From 776f707b5bb67d4c0c15f981b5a1b6d7f3a9cebc Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Sat, 22 Mar 2025 14:24:57 -0700
+Subject: [PATCH 4/5] Fix signatures for getenv/getopt
+
+GCC-15 complains about missing parameters, this gets found
+out when using non-glibc ( e.g. musl ) C library
+
+Fixes
+lib/fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
+|   124 | extern char *getenv ();
+|       |              ^~~~~~
+
+src/getopt.c: Define parameters of getenv() and getopt().
+src/getopt.h: Ditto.
+---
+Link: https://lists.gnu.org/archive/html/bug-make/2025-03/msg00032.html
+ src/getopt.c | 2 +-
+ src/getopt.h | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/getopt.c b/src/getopt.c
+index 7a792de8..76251ccb 100644
+--- a/src/getopt.c
++++ b/src/getopt.c
+@@ -202,7 +202,7 @@ static char *posixly_correct;
+    whose names are inconsistent.  */
+ 
+ #ifndef getenv
+-extern char *getenv ();
++extern char *getenv (const char *);
+ #endif
+ 
+ static char *
+diff --git a/src/getopt.h b/src/getopt.h
+index df18ceeb..d8bb2263 100644
+--- a/src/getopt.h
++++ b/src/getopt.h
+@@ -102,7 +102,7 @@ struct option
+    errors, only prototype getopt for the GNU C library.  */
+ extern int getopt (int argc, char *const *argv, const char *shortopts);
+ #else /* not __GNU_LIBRARY__ */
+-extern int getopt ();
++extern int getopt (int,  char * const*, const char *);
+ #endif /* __GNU_LIBRARY__ */
+ extern int getopt_long (int argc, char *const *argv, const char *shortopts,
+ 		        const struct option *longopts, int *longind);
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/gn/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch b/pkgs/by-name/gn/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch
new file mode 100644
index 000000000000..c594ba27c2a9
--- /dev/null
+++ b/pkgs/by-name/gn/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch
@@ -0,0 +1,34 @@
+From a4169ae60a7cb2c2bc788daa2c91441cc807acbc Mon Sep 17 00:00:00 2001
+From: Yureka <yuka@yuka.dev>
+Date: Mon, 22 Dec 2025 20:53:31 +0100
+Subject: [PATCH 5/5] Fix signatures for getenv/getopt
+
+As the previous commit, this fixes GCC-15 complaining about mismatching
+definitions with non-glibc (musl) C library.
+
+Fixes
+lib/fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
+|   124 | extern char *getenv ();
+|       |              ^~~~~~
+
+lib/fnmatch.c: Define parameters of getenv()
+---
+ lib/fnmatch.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/fnmatch.c b/lib/fnmatch.c
+index 01da376b..cb1c856b 100644
+--- a/lib/fnmatch.c
++++ b/lib/fnmatch.c
+@@ -121,7 +121,7 @@ USA.  */
+    whose names are inconsistent.  */
+ 
+ # if !defined _LIBC && !defined getenv
+-extern char *getenv ();
++extern char *getenv (const char *);
+ # endif
+ 
+ # ifndef errno
+-- 
+2.51.2
+
diff --git a/pkgs/development/tools/build-managers/gnumake/default.nix b/pkgs/development/tools/build-managers/gnumake/default.nix
deleted file mode 100644
index 65d53dd648d9..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  gettext,
-  gnumake,
-  guile,
-  guileSupport ? false,
-  # avoid guile depend on bootstrap to prevent dependency cycles
-  inBootstrap ? false,
-  pkg-config,
-  texinfo,
-  versionCheckHook,
-}:
-
-let
-  guileEnabled = guileSupport && !inBootstrap;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnumake";
-  version = "4.4.1";
-
-  src = fetchurl {
-    url = "mirror://gnu/make/make-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-3Rb7HWe/q3mnL16DkHNcSePo5wtJRaFasfgd23hlj7M=";
-  };
-
-  # To update patches:
-  #  $ version=4.4.1
-  #  $ git clone https://git.savannah.gnu.org/git/make.git
-  #  $ cd make && git checkout -b nixpkgs $version
-  #  $ git am --directory=../patches
-  #  $ # make changes, resolve conflicts, etc.
-  #  $ git format-patch --output-directory ../patches --diff-algorithm=histogram $version
-  #
-  # TODO: stdenv’s setup.sh should be aware of patch directories. It’s very
-  # convenient to keep them in a separate directory but we can defer listing the
-  # directory until derivation realization to avoid unnecessary Nix evaluations.
-  patches = lib.filesystem.listFilesRecursive ./patches;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ]
-  ++ lib.optionals (!inBootstrap) [ texinfo ];
-
-  buildInputs =
-    lib.optionals guileEnabled [ guile ]
-    # gettext gets pulled in via autoreconfHook because strictDeps is not set,
-    # and is linked against. Without this, it doesn't end up in HOST_PATH.
-    # TODO: enable strictDeps, and either make this dependency explicit, or remove it
-    ++ lib.optional stdenv.isCygwin gettext;
-
-  configureFlags =
-    lib.optional guileEnabled "--with-guile"
-    # fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
-    ++ lib.optional stdenv.hostPlatform.isCygwin "CFLAGS=-std=gnu17";
-
-  outputs = [
-    "out"
-    "man"
-    "info"
-  ]
-  ++ lib.optionals (!inBootstrap) [ "doc" ];
-
-  postBuild = lib.optionalString (!inBootstrap) ''
-    makeinfo --html --no-split doc/make.texi
-  '';
-
-  postInstall = lib.optionalString (!inBootstrap) ''
-    install -Dm644 make.html \
-      --target-directory="$doc"/share/doc/"$pname"-"$version"
-  '';
-
-  separateDebugInfo = true;
-
-  doCheck = true;
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  passthru.tests = {
-    # make sure that the override doesn't break bootstrapping
-    gnumakeWithGuile = gnumake.override { guileSupport = true; };
-  };
-
-  meta = {
-    description = "Tool to control the generation of non-source files from sources";
-    longDescription = ''
-      Make is a tool which controls the generation of executables and
-      other non-source files of a program from the program's source
-      files.
-
-      Make gets its knowledge of how to build your program from a file
-      called the makefile, which lists each of the non-source files
-      and how to compute it from other files.  When you write a
-      program, you should write a makefile for it, so that it is
-      possible to use Make to build and install the program.
-    '';
-    homepage = "https://www.gnu.org/software/make/";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "make";
-    maintainers = with lib.maintainers; [ mdaniels5757 ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch b/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
deleted file mode 100644
index cd30fd38be02..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 532276a537fbfc08c946c9f808f1b0bb54e16523 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Sat, 24 Apr 2021 10:11:40 +0200
-Subject: [PATCH 1/5] No impure bin sh
-
-default_shell is used to populuate default shell used to execute jobs.
-Unless SHELL is set to a different value this would be /bin/sh.
-Our stdenv provides sh in form of bash anyway. Having this value not
-hard-coded has some advantages:
-
-- It would ensure that on all systems it uses sh from its PATH rather
-  than /bin/sh, which helps as different systems might have different
-  shells there (bash vs. dash)
-- In the past I had issues with LD_PRELOAD with BEAR, where /bin/sh
-  used a different glibc than BEAR which came from my development shell.
-
-Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
----
- src/job.c | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/job.c b/src/job.c
-index ea885614..1f26e0e8 100644
---- a/src/job.c
-+++ b/src/job.c
-@@ -76,7 +76,7 @@ char * vms_strsignal (int status);
- 
- #else
- 
--const char *default_shell = "/bin/sh";
-+const char *default_shell = "sh";
- int batch_mode_shell = 0;
- 
- #endif
-@@ -2470,8 +2470,8 @@ child_execute_job (struct childbase *child, int good_stdin, char **argv)
-       nargv[1] = cmd;
-       memcpy (&nargv[2], &argv[1], sizeof (char *) * l);
- 
--      while ((r = posix_spawn (&pid, nargv[0], &fa, &attr, nargv,
--                               child->environment)) == EINTR)
-+      while ((r = posix_spawnp (&pid, nargv[0], &fa, &attr, nargv,
-+                                child->environment)) == EINTR)
-         ;
- 
-       free (nargv);
--- 
-2.51.2
-
diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch b/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch
deleted file mode 100644
index 49f6e3543e7a..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/patches/0002-Remove-impure-dirs.patch
+++ /dev/null
@@ -1,44 +0,0 @@
-From 99dcf18f8c66c25e17e0b84c005b03000312eb8f Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Sat, 24 Apr 2021 10:20:16 +0200
-Subject: [PATCH 2/5] Remove impure dirs
-
-Purity: don't look for library dependencies (of the form `-lfoo') in
-/lib and /usr/lib. It's a stupid feature anyway. Likewise, when
-searching for included Makefiles, don't look in /usr/include and
-friends.
----
- src/read.c   | 3 ---
- src/remake.c | 2 --
- 2 files changed, 5 deletions(-)
-
-diff --git a/src/read.c b/src/read.c
-index b0fc1e1f..d6b41c17 100644
---- a/src/read.c
-+++ b/src/read.c
-@@ -111,9 +111,6 @@ static const char *default_include_directories[] =
-     INCLUDEDIR,
- #endif
- #ifndef _AMIGA
--    "/usr/gnu/include",
--    "/usr/local/include",
--    "/usr/include",
- #endif
-     0
-   };
-diff --git a/src/remake.c b/src/remake.c
-index fe67ab28..1b76560c 100644
---- a/src/remake.c
-+++ b/src/remake.c
-@@ -1690,8 +1690,6 @@ library_search (const char *lib, FILE_TIMESTAMP *mtime_ptr)
-   static const char *dirs[] =
-     {
- #ifndef _AMIGA
--      "/lib",
--      "/usr/lib",
- #endif
- #if defined(WINDOWS32) && !defined(LIBDIR)
- /*
--- 
-2.51.2
-
diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch b/pkgs/development/tools/build-managers/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
deleted file mode 100644
index a48b6192d2b1..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/patches/0003-Do-not-search-for-a-C-compiler-and-set-MAKE_CXX.patch
+++ /dev/null
@@ -1,83 +0,0 @@
-From e63470a43889be3f61c71ca31e57b4e3c3da5961 Mon Sep 17 00:00:00 2001
-From: Ivan Trubach <mr.trubach@icloud.com>
-Date: Sat, 17 Aug 2024 22:35:03 +0300
-Subject: [PATCH 3/5] Do not search for a C++ compiler and set MAKE_CXX
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Removes unnecessary reference to C++ compiler if CXX is set to an
-absolute path. If CXX is not an absolute path, we avoid defaulting CXX
-to a compiler name that was used to build the package.
-
-Context: GNU Make defines default values for CC, CXX and other
-environment variables. For CXX, it usually defaults to g++, however,
-FreeBSD and OpenBSD no longer ship GCC as a system compiler (and use
-Clang instead). For C compiler, POSIX standardizes the name to be "cc",
-but there is no such standard for C++ compiler name. As a fix, GNU Make
-uses CXX set for build as a default (via MAKE_CXX preprocessor macro in
-the source code).
-
-We revert the change that added this behavior and set the default to c++
-or g++ that does not depend on the build platform.
-
-In stdenv, CXX environment variable is always defined and overrides the
-default value.
-
-References:
- • https://savannah.gnu.org/bugs/?63668
- • https://git.savannah.gnu.org/cgit/make.git/commit/?id=ffa28f3914ff402b3915f75e4fed86ac6fb1449d
----
- configure.ac  |  2 --
- src/default.c | 19 ++++++-------------
- 2 files changed, 6 insertions(+), 15 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index cd785754..41a65307 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -37,8 +37,6 @@ AM_INIT_AUTOMAKE([1.16.1 foreign -Werror -Wall])
- # Checks for programs.
- AC_USE_SYSTEM_EXTENSIONS
- AC_PROG_CC
--AC_PROG_CXX
--AC_DEFINE_UNQUOTED(MAKE_CXX, ["$CXX"], [Default C++ compiler.])
- 
- # Configure gnulib
- gl_EARLY
-diff --git a/src/default.c b/src/default.c
-index e396269b..78ba402f 100644
---- a/src/default.c
-+++ b/src/default.c
-@@ -528,22 +528,15 @@ static const char *default_variables[] =
- #ifdef GCC_IS_NATIVE
-     "CC", "gcc",
-     "OBJC", "gcc",
-+# ifdef __MSDOS__
-+    "CXX", "gpp",       /* g++ is an invalid name on MSDOS */
-+# else
-+    "CXX", "g++",
-+# endif /* __MSDOS__ */
- #else
-     "CC", "cc",
-     "OBJC", "cc",
--#endif
--#ifdef MAKE_CXX
--    "CXX", MAKE_CXX,
--#else
--# ifdef GCC_IS_NATIVE
--#  ifdef __MSDOS__
--    "CXX", "gpp",       /* g++ is an invalid name on MSDOS */
--#  else
--    "CXX", "gcc",
--#  endif /* __MSDOS__ */
--# else
--    "CXX", "g++",
--# endif
-+    "CXX", "c++",
- #endif
-     /* This expands to $(CO) $(COFLAGS) $< $@ if $@ does not exist,
-        and to the empty string if $@ does exist.  */
--- 
-2.51.2
-
diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch b/pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
deleted file mode 100644
index f37b7a49e341..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/patches/0004-Fix-signatures-for-getenv-getopt.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 776f707b5bb67d4c0c15f981b5a1b6d7f3a9cebc Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Sat, 22 Mar 2025 14:24:57 -0700
-Subject: [PATCH 4/5] Fix signatures for getenv/getopt
-
-GCC-15 complains about missing parameters, this gets found
-out when using non-glibc ( e.g. musl ) C library
-
-Fixes
-lib/fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
-|   124 | extern char *getenv ();
-|       |              ^~~~~~
-
-src/getopt.c: Define parameters of getenv() and getopt().
-src/getopt.h: Ditto.
----
-Link: https://lists.gnu.org/archive/html/bug-make/2025-03/msg00032.html
- src/getopt.c | 2 +-
- src/getopt.h | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/getopt.c b/src/getopt.c
-index 7a792de8..76251ccb 100644
---- a/src/getopt.c
-+++ b/src/getopt.c
-@@ -202,7 +202,7 @@ static char *posixly_correct;
-    whose names are inconsistent.  */
- 
- #ifndef getenv
--extern char *getenv ();
-+extern char *getenv (const char *);
- #endif
- 
- static char *
-diff --git a/src/getopt.h b/src/getopt.h
-index df18ceeb..d8bb2263 100644
---- a/src/getopt.h
-+++ b/src/getopt.h
-@@ -102,7 +102,7 @@ struct option
-    errors, only prototype getopt for the GNU C library.  */
- extern int getopt (int argc, char *const *argv, const char *shortopts);
- #else /* not __GNU_LIBRARY__ */
--extern int getopt ();
-+extern int getopt (int,  char * const*, const char *);
- #endif /* __GNU_LIBRARY__ */
- extern int getopt_long (int argc, char *const *argv, const char *shortopts,
- 		        const struct option *longopts, int *longind);
--- 
-2.51.2
-
diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch b/pkgs/development/tools/build-managers/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch
deleted file mode 100644
index c594ba27c2a9..000000000000
--- a/pkgs/development/tools/build-managers/gnumake/patches/0005-Fix-signatures-for-getenv-getopt.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From a4169ae60a7cb2c2bc788daa2c91441cc807acbc Mon Sep 17 00:00:00 2001
-From: Yureka <yuka@yuka.dev>
-Date: Mon, 22 Dec 2025 20:53:31 +0100
-Subject: [PATCH 5/5] Fix signatures for getenv/getopt
-
-As the previous commit, this fixes GCC-15 complaining about mismatching
-definitions with non-glibc (musl) C library.
-
-Fixes
-lib/fnmatch.c:124:14: error: conflicting types for 'getenv'; have 'char *(void)'
-|   124 | extern char *getenv ();
-|       |              ^~~~~~
-
-lib/fnmatch.c: Define parameters of getenv()
----
- lib/fnmatch.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/lib/fnmatch.c b/lib/fnmatch.c
-index 01da376b..cb1c856b 100644
---- a/lib/fnmatch.c
-+++ b/lib/fnmatch.c
-@@ -121,7 +121,7 @@ USA.  */
-    whose names are inconsistent.  */
- 
- # if !defined _LIBC && !defined getenv
--extern char *getenv ();
-+extern char *getenv (const char *);
- # endif
- 
- # ifndef errno
--- 
-2.51.2
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 585a7e4cf9a8..5827ceee04ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5756,8 +5756,6 @@ with pkgs;
 
   m4 = gnum4;
 
-  gnumake = callPackage ../development/tools/build-managers/gnumake { };
-
   gradle-packages = callPackage ../development/tools/build-managers/gradle { };
 
   gradle_7-unwrapped = gradle-packages.gradle_7;
