From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] compilers: expose native invocation and default-header policy
Date: Fri, 24 Jul 2026 02:02:45 +0000
Message-ID: <545092.patch.9ea6ac8b8df8@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/9ea6ac8b8df80fc5c6724c8ef0a9fb9bf42275fa
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve response-file argument boundaries and interpret private invocation frames in GCC and Clang. Bind selected header providers through native lookup while retaining driver personalities and suppression semantics.

Assisted-by: Codex
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../gcc/common/libiberty-primary-query.patch  |  78 +++
 .../common/libiberty-writeargv-newlines.patch |  96 +++
 .../gcc/common/native-default-includes.patch  | 323 +++++++++
 .../gcc/common/native-primary-query.patch     | 481 ++++++++++++++
 pkgs/development/compilers/gcc/default.nix    |   3 +
 .../compilers/gcc/ng/common/gcc/default.nix   |  20 +-
 .../gcc/ng/common/libiberty/default.nix       |  17 +-
 .../15/native-primary-query-effects.patch     |  38 ++
 .../gcc/patches/16/cxx23-nostdincxx.patch     |  45 ++
 .../native-primary-query-diagnostic-log.patch |  70 ++
 .../compilers/gcc/patches/default.nix         |  23 +-
 .../compilers/llvm/common/clang/default.nix   |  33 +
 .../clang/native-cl-environment-policy.patch  | 139 ++++
 .../clang/native-default-includes.patch       | 205 ++++++
 .../clang/native-default-options-legacy.patch |  25 +
 .../common/clang/native-default-options.patch |  25 +
 .../clang/native-forwarded-policy.patch       | 262 ++++++++
 .../clang/native-immediate-query-23.patch     |  20 +
 .../clang/native-primary-query-19-api.patch   |  42 ++
 .../native-primary-query-legacy-api.patch     |  18 +
 .../common/clang/native-primary-query.patch   | 615 ++++++++++++++++++
 .../clang/native-repeatable-inputs.patch      | 119 ++++
 .../common/clang/native-target-mode.patch     |  83 +++
 .../swift/by-name/ll/llvmPackages/package.nix |   8 +
 .../clang/native-primary-query-cache-21.patch |  19 +
 .../clang/native-primary-query-cache.patch    |  26 +
 ...dlib-flags-from-the-wrapped-compiler.patch | 166 +++--
 .../tools/misc/binutils/2.38/default.nix      |   4 +
 .../tools/misc/binutils/default.nix           |   3 +
 .../minimal-bootstrap/binutils/default.nix    |   1 +
 .../minimal-bootstrap/binutils/static.nix     |   1 +
 .../linux/minimal-bootstrap/gcc/10.nix        |   3 +
 .../linux/minimal-bootstrap/gcc/common.nix    |   2 +
 33 files changed, 2958 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/development/compilers/gcc/common/libiberty-primary-query.patch
 create mode 100644 pkgs/development/compilers/gcc/common/libiberty-writeargv-newlines.patch
 create mode 100644 pkgs/development/compilers/gcc/common/native-default-includes.patch
 create mode 100644 pkgs/development/compilers/gcc/common/native-primary-query.patch
 create mode 100644 pkgs/development/compilers/gcc/patches/15/native-primary-query-effects.patch
 create mode 100644 pkgs/development/compilers/gcc/patches/16/cxx23-nostdincxx.patch
 create mode 100644 pkgs/development/compilers/gcc/patches/16/native-primary-query-diagnostic-log.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-cl-environment-policy.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-default-includes.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-default-options-legacy.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-default-options.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-forwarded-policy.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-immediate-query-23.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-primary-query-19-api.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-primary-query-legacy-api.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-primary-query.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-repeatable-inputs.patch
 create mode 100644 pkgs/development/compilers/llvm/common/clang/native-target-mode.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache-21.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache.patch

diff --git a/pkgs/development/compilers/gcc/common/libiberty-primary-query.patch b/pkgs/development/compilers/gcc/common/libiberty-primary-query.patch
new file mode 100644
index 000000000000..0f4bfa0136b5
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/libiberty-primary-query.patch
@@ -0,0 +1,78 @@
+From 13c139b686c5eea9a0dedbc4ecdadcdca86ffe40 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 17:40:26 -0700
+Subject: [PATCH] libiberty: expose response-origin and explicit
+ scratch-directory operations
+
+Let native compiler queries preserve response argument origins through the
+existing parser and select owned scratch storage without changing TMPDIR.
+Keep this archive interface shared by monolithic and split GCC packages.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ include/libiberty.h        |  9 +++++++++
+ libiberty/argv.c           |  9 +++++++++
+ libiberty/make-temp-file.c | 13 +++++++++++++
+ 3 files changed, 31 insertions(+)
+
+diff --git a/include/libiberty.h b/include/libiberty.h
+index d4e8791..8ec1c6e 100644
+--- a/include/libiberty.h
++++ b/include/libiberty.h
+@@ -88,2 +88,8 @@ extern void expandargv (int *, char ***);
+ 
++/* As expandargv, notifying CALLBACK when one argument at INDEX is replaced
++   by COUNT arguments.  This preserves caller-owned origin metadata without
++   duplicating response parsing or resetting the expansion budget.  */
++extern void expandargv_with_callback (int *, char ***,
++                                     void (*) (void *, int, size_t), void *);
++
+ /* Write argv to an @-file, inserting necessary quoting.  */
+@@ -263,2 +269,5 @@ extern const char *choose_tmpdir (void) ATTRIBUTE_RETURNS_NONNULL;
+ 
++/* Select an explicit scratch directory before requesting temporary names.  */
++extern void set_tmpdir (const char *);
++
+ /* Choose a temporary directory to use for scratch files.  */
+diff --git a/libiberty/argv.c b/libiberty/argv.c
+index c64db28..a1bebd5 100644
+--- a/libiberty/argv.c
++++ b/libiberty/argv.c
+@@ -359,2 +359,9 @@ void
+ expandargv (int *argcp, char ***argvp)
++{
++  expandargv_with_callback (argcp, argvp, NULL, NULL);
++}
++
++void
++expandargv_with_callback (int *argcp, char ***argvp,
++                          void (*callback) (void *, int, size_t), void *data)
+ {
+@@ -444,2 +451,4 @@ expandargv (int *argcp, char ***argvp)
+ 	++file_argc;
++      if (callback)
++        callback (data, i, file_argc);
+       /* Free the original option's memory.  */
+diff --git a/libiberty/make-temp-file.c b/libiberty/make-temp-file.c
+index 01aa8cc..da311b5 100644
+--- a/libiberty/make-temp-file.c
++++ b/libiberty/make-temp-file.c
+@@ -105,2 +105,15 @@ static char *memoized_tmpdir;
+ 
++/* Select explicit scratch storage without changing the process environment.
++   Callers validate and own DIRECTORY and call this before using temporary
++   names or retaining the result of choose_tmpdir.  */
++void
++set_tmpdir (const char *directory)
++{
++  const char separator[] = { DIR_SEPARATOR, 0 };
++  char *tmpdir = concat (directory, separator, NULL);
++  free (memoized_tmpdir);
++  memoized_tmpdir = tmpdir;
++}
++
++
+ /*
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/common/libiberty-writeargv-newlines.patch b/pkgs/development/compilers/gcc/common/libiberty-writeargv-newlines.patch
new file mode 100644
index 000000000000..894955961c36
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/libiberty-writeargv-newlines.patch
@@ -0,0 +1,96 @@
+From 7af95e84e13ba6e3b88e27261c16905815ad11fe Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Fri, 9 Oct 2026 00:40:38 +0000
+Subject: [PATCH] libiberty: preserve literal newlines in writeargv response
+ files
+
+buildargv removes backslash-newline as a line continuation.  writeargv
+escapes every whitespace byte, so reading its output silently removes
+literal newlines from argument values.  GCC linking through collect2
+exposes this with object filenames containing a newline.  Older writers
+also encounter it when their output is consumed by a newer native parser.
+
+Write each newline as a quoted fragment.  Leave all other output spelling
+and the parser's line-continuation rules unchanged, including the existing
+representation of empty arguments.  Add a native writer/parser round-trip
+test for whitespace, quotes, backslashes, dollar, backtick and empty values.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ libiberty/argv.c                      | 10 ++++++++
+ libiberty/testsuite/test-expandargv.c | 37 +++++++++++++++++++++++++++
+ 2 files changed, 47 insertions(+)
+
+diff --git a/libiberty/argv.c b/libiberty/argv.c
+index c64db28..a2fb912 100644
+--- a/libiberty/argv.c
++++ b/libiberty/argv.c
+@@ -309,4 +309,14 @@ writeargv (char * const *argv, FILE *f)
+           char c = *arg;
+ 
++          /* Backslash-newline is a line continuation for buildargv.
++             Preserve literal newlines with a quoted fragment instead.  */
++          if (c == '\n')
++            {
++              if (EOF == fputs ("\"\n\"", f))
++                return 1;
++              arg++;
++              continue;
++            }
++
+           if (ISSPACE(c) || c == '\\' || c == '\'' || c == '"')
+             if (EOF == fputc ('\\', f))
+diff --git a/libiberty/testsuite/test-expandargv.c b/libiberty/testsuite/test-expandargv.c
+index b6cdaa3..dcaf090 100644
+--- a/libiberty/testsuite/test-expandargv.c
++++ b/libiberty/testsuite/test-expandargv.c
+@@ -435,4 +435,40 @@ run_tests (const char **test_data)
+ }
+ 
++/* Check that writeargv preserves argument values when read by buildargv.  */
++static int
++test_writeargv (void)
++{
++  char *args[] = { "", "ordinary", "a b", "a\tb", "a\nb", "\n",
++                   "\\\n", "\r\n", "\v\f", "'\"\\", "$name`command`",
++                   "trailing\\", NULL };
++  FILE *f = tmpfile ();
++  char *buffer, **parsed;
++  long length;
++  int i, failed = 0;
++
++  if (f == NULL || writeargv (args, f) != 0 || fflush (f) != 0)
++    fatal_error (__LINE__, "Failed to write argv.", errno);
++  length = ftell (f);
++  if (length < 0 || fseek (f, 0, SEEK_SET) != 0)
++    fatal_error (__LINE__, "Failed to rewind argv.", errno);
++  buffer = xmalloc (length + 1);
++  if (fread (buffer, 1, length, f) != (size_t) length)
++    fatal_error (__LINE__, "Failed to read argv.", errno);
++  buffer[length] = '\0';
++  if (fclose (f) != 0)
++    fatal_error (__LINE__, "Failed to close argv.", errno);
++
++  parsed = buildargv (buffer);
++  for (i = 0; args[i] != NULL && parsed[i] != NULL; ++i)
++    if (strcmp (args[i], parsed[i]) != 0)
++      failed = 1;
++  if (args[i] != NULL || parsed[i] != NULL)
++    failed = 1;
++  printf ("%s: test-writeargv-roundtrip.\n", failed ? "FAIL" : "PASS");
++  free (buffer);
++  freeargv (parsed);
++  return failed;
++}
++
+ /* main:
+     Run tests. 
+@@ -455,4 +491,5 @@ main(int argc, char **argv)
+ 
+   fails = run_tests (test_data);
++  fails += test_writeargv ();
+   if (!fails)
+     exit (EXIT_SUCCESS);
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/common/native-default-includes.patch b/pkgs/development/compilers/gcc/common/native-default-includes.patch
new file mode 100644
index 000000000000..2779793d2016
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/native-default-includes.patch
@@ -0,0 +1,323 @@
+From b0948193a07099c217cb5077db6c17c89821eb84 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Tue, 29 Sep 2026 07:26:03 -0700
+Subject: [PATCH] gcc: bind selected C++ and libc headers within native
+ defaults
+
+---
+ gcc/c-family/c-opts.cc |   4 ++
+ gcc/c-family/c.opt     |   4 ++
+ gcc/common.opt         |   4 ++
+ gcc/fortran/cpp.cc     |   4 ++
+ gcc/fortran/lang.opt   |   4 ++
+ gcc/incpath.cc         | 139 +++++++++++++++++++++++++++++++++++++++--
+ gcc/incpath.h          |   2 +
+ 7 files changed, 155 insertions(+), 6 deletions(-)
+
+diff --git a/gcc/c-family/c-opts.cc b/gcc/c-family/c-opts.cc
+index 108eaab..311baf5 100644
+--- a/gcc/c-family/c-opts.cc
++++ b/gcc/c-family/c-opts.cc
+@@ -615,6 +615,10 @@ c_common_handle_option (size_t scode, const char *arg, HOST_WIDE_INT value,
+       sysroot = arg;
+       break;
+ 
++    case OPT_idefaultsystem:
++      add_default_system_path (arg);
++      break;
++
+     case OPT_isystem:
+       add_path (xstrdup (arg), INC_SYSTEM, 0, true);
+       break;
+diff --git a/gcc/c-family/c.opt b/gcc/c-family/c.opt
+index 75b6531..f373931 100644
+--- a/gcc/c-family/c.opt
++++ b/gcc/c-family/c.opt
+@@ -2498,6 +2498,10 @@ isysroot
+ C ObjC C++ ObjC++ Joined Separate MissingArgError(missing path after %qs)
+ -isysroot <dir>	Set <dir> to be the system root directory.
+ 
++idefaultsystem
++C ObjC C++ ObjC++ Joined Separate MissingArgError(missing path after %qs)
++-idefaultsystem <dir> Add a suppressible toolchain default at this system include position.
++
+ isystem
+ C ObjC C++ ObjC++ Joined Separate MissingArgError(missing path after %qs)
+ -isystem <dir>	Add <dir> to the start of the system include path.
+diff --git a/gcc/common.opt b/gcc/common.opt
+index e3fa0da..19fafb8 100644
+--- a/gcc/common.opt
++++ b/gcc/common.opt
+@@ -1336,6 +1336,10 @@ fdebug-prefix-map=
+ Common Joined RejectNegative Var(common_deferred_options) Defer
+ -fdebug-prefix-map=<old>=<new>	Map one directory name to another in debug information.
+ 
++fdefault-include-map=
++Common Joined RejectNegative Var(flag_default_include_map)
++Bind selected C++ and libc default headers from FILE.
++
+ ffile-prefix-map=
+ Common Joined RejectNegative Var(common_deferred_options) Defer
+ -ffile-prefix-map=<old>=<new>	Map one directory name to another in compilation result.
+diff --git a/gcc/fortran/cpp.cc b/gcc/fortran/cpp.cc
+index 1b70420..34de5a5 100644
+--- a/gcc/fortran/cpp.cc
++++ b/gcc/fortran/cpp.cc
+@@ -346,6 +346,10 @@ gfc_cpp_handle_option (size_t scode, const char *arg, int value ATTRIBUTE_UNUSED
+       gfc_cpp_add_include_path_after (xstrdup(arg), true);
+       break;
+ 
++    case OPT_idefaultsystem:
++      add_default_bracket_path (arg);
++      break;
++
+     case OPT_imultilib:
+       gfc_cpp_option.multilib = arg;
+       break;
+diff --git a/gcc/fortran/lang.opt b/gcc/fortran/lang.opt
+index 7826a1a..46a8535 100644
+--- a/gcc/fortran/lang.opt
++++ b/gcc/fortran/lang.opt
+@@ -878,6 +878,10 @@ idirafter
+ Fortran Joined Separate
+ ; Documented in C
+ 
++idefaultsystem
++Fortran Joined Separate
++; Documented in C
++
+ imultilib
+ Fortran Joined Separate
+ ; Documented in C
+diff --git a/gcc/incpath.cc b/gcc/incpath.cc
+index c1bbfd3..deaff67 100644
+--- a/gcc/incpath.cc
++++ b/gcc/incpath.cc
+@@ -18,6 +18,8 @@
+    <http://www.gnu.org/licenses/>.  */
+ 
+ #include "config.h"
++#define INCLUDE_STRING
++#define INCLUDE_VECTOR
+ #include "system.h"
+ #include "coretypes.h"
+ #include "target.h"
+@@ -26,6 +28,8 @@
+ #include "intl.h"
+ #include "incpath.h"
+ #include "cppdefault.h"
++#include "options.h"
++#include "diagnostic-core.h"
+ 
+ /* Microsoft Windows does not natively support inodes.
+    VMS has non-numeric inodes.  */
+@@ -62,6 +66,8 @@ static struct cpp_dir *remove_duplicates (cpp_reader *, struct cpp_dir *,
+ /* Include chains heads and tails.  */
+ static struct cpp_dir *heads[INC_MAX];
+ static struct cpp_dir *tails[INC_MAX];
++struct default_path { cpp_dir *path; incpath_kind chain; };
++static std::vector<default_path> default_paths;
+ 
+ static bool quote_ignores_source_dir;
+ enum { REASON_QUIET = 0, REASON_NOENT, REASON_DUP, REASON_DUP_SYS };
+@@ -125,11 +131,93 @@ add_env_var_paths (const char *env_var, incpath_kind chain)
+     }
+ }
+ 
++
++/* Bind exact C++ (1 or 2) and libc (0) providers, one per line: kind,
++   tab, absolute path.  A present, empty file removes both provider families.  */
++static void
++read_include_map (const char *file, std::vector<std::string> &paths,
++                  std::vector<default_include> &entries)
++{
++  FILE *stream = fopen (file, "rb");
++  if (!stream)
++    fatal_error (UNKNOWN_LOCATION, "cannot open default include map %qs: %m", file);
++  std::string line;
++  for (int c; (c = fgetc (stream)) != EOF;)
++    {
++      if (c == 0)
++        fatal_error (UNKNOWN_LOCATION, "NUL in default include map %qs", file);
++      if (c == '\n')
++        {
++          paths.push_back (line);
++          line.clear ();
++        }
++      else
++        line.push_back (c);
++    }
++  bool failed = ferror (stream);
++  fclose (stream);
++  if (failed)
++    fatal_error (UNKNOWN_LOCATION, "cannot read default include map %qs", file);
++  if (!line.empty ())
++    paths.push_back (line);
++  entries.reserve (paths.size () + 1);
++  for (const std::string &path : paths)
++    {
++      if (path.size () < 3 || path[0] < '0' || path[0] > '2'
++          || path[1] != '\t' || path[2] != '/'
++          || path.find ('\t', 2) != std::string::npos)
++        fatal_error (UNKNOWN_LOCATION, "invalid default include map entry in %qs", file);
++      char kind = path[0] - '0';
++      entries.push_back ({path.c_str () + 2, nullptr,
++                          kind, char (kind != 0), 0, 0});
++    }
++}
++
+ /* Append the standard include chain defined in cppdefault.cc.  */
+ static void
+ add_standard_paths (const char *sysroot, const char *iprefix,
+ 		    const char *imultilib, int cxx_stdinc)
+ {
++  std::vector<default_include> entries;
++  std::vector<default_include> selected;
++  std::vector<std::string> paths;
++  std::vector<char> bound;
++  const default_include *defaults = cpp_include_defaults;
++  if (flag_default_include_map)
++    {
++      read_include_map (flag_default_include_map, paths, selected);
++      bool libc_done = false;
++      auto append = [&] (default_include entry, bool is_bound) {
++        entries.push_back (entry);
++        bound.push_back (is_bound);
++      };
++      auto select = [&] (bool cxx) {
++        for (const default_include &entry : selected)
++          if ((entry.cplusplus != 0) == cxx)
++            append (entry, true);
++      };
++      /* Linux tables place the C++ family first.  */
++      select (true);
++      for (const default_include *entry = cpp_include_defaults;
++           entry->fname; ++entry)
++        {
++          if (entry->cplusplus != 0)
++            continue;
++          /* Both the usual Linux and musl tables mark their native libc
++             entries as C-only and sysrooted; local includes are C++ aware.  */
++          else if (entry->add_sysroot && !entry->cxx_aware)
++            {
++              if (!libc_done)
++                { select (false); libc_done = true; }
++            }
++          else
++            append (*entry, false);
++        }
++      if (!libc_done)
++        select (false);
++      append ({nullptr, nullptr, 0, 0, 0, 0}, false);
++      defaults = entries.data ();
++    }
+   const struct default_include *p;
+   int relocated = cpp_relocated ();
+   size_t len;
+@@ -139,10 +227,11 @@ add_standard_paths (const char *sysroot, const char *iprefix,
+       /* Look for directories that start with the standard prefix.
+ 	 "Translate" them, i.e. replace /usr/local/lib/gcc... with
+ 	 IPREFIX and search them first.  */
+-      for (p = cpp_include_defaults; p->fname; p++)
++      for (p = defaults; p->fname; p++)
+ 	{
+-	  if (p->cplusplus == 0
+-	      || (cxx_stdinc && (p->cplusplus == flag_stdlib_kind)))
++	  if ((!flag_default_include_map || !bound[p - defaults])
++	      && (p->cplusplus == 0
++	          || (cxx_stdinc && (p->cplusplus == flag_stdlib_kind))))
+ 	    {
+ 	      /* Should we be translating sysrooted dirs too?  Assume
+ 		 that iprefix and sysroot are mutually exclusive, for
+@@ -171,7 +260,7 @@ add_standard_paths (const char *sysroot, const char *iprefix,
+ 	}
+     }
+ 
+-  for (p = cpp_include_defaults; p->fname; p++)
++  for (p = defaults; p->fname; p++)
+     {
+       if (p->cplusplus == 0
+ 	  || (cxx_stdinc && (p->cplusplus == flag_stdlib_kind)))
+@@ -189,7 +278,8 @@ add_standard_paths (const char *sysroot, const char *iprefix,
+ 	      str = concat (sysroot_no_trailing_dir_separator, p->fname, NULL);
+ 	      free (sysroot_no_trailing_dir_separator);
+ 	    }
+-	  else if (!p->add_sysroot && relocated
++	  else if ((!flag_default_include_map || !bound[p - defaults])
++		   && !p->add_sysroot && relocated
+ 		   && !filename_ncmp (p->fname, cpp_PREFIX, cpp_PREFIX_len))
+ 	    {
+  	      static const char *relocated_prefix;
+@@ -444,6 +534,22 @@ add_cpp_dir_path (cpp_dir *p, incpath_kind chain)
+   tails[chain] = p;
+ }
+ 
++/* Mark a toolchain default while retaining its order among -isystem paths.  */
++void
++add_default_system_path (const char *path)
++{
++  add_path (xstrdup (path), INC_SYSTEM, 0, false);
++  default_paths.push_back ({tails[INC_SYSTEM], INC_SYSTEM});
++}
++
++/* Fortran keeps its preprocessor paths in the bracket chain.  */
++void
++add_default_bracket_path (const char *path)
++{
++  add_path (xstrdup (path), INC_BRACKET, 0, true);
++  default_paths.push_back ({tails[INC_BRACKET], INC_BRACKET});
++}
++
+ /* Add PATH to the include chain CHAIN. PATH must be malloc-ed and
+    NUL-terminated.  */
+ void
+@@ -502,6 +608,28 @@ register_include_chains (cpp_reader *pfile, const char *sysroot,
+   else
+     cxx_stdinc = false;
+ 
++  /* Keep position among explicit include options, but suppress these
++     marked defaults after all options, including -Wp,-nostdinc, are known.  */
++  if (!stdinc)
++    for (default_path marked : default_paths)
++      {
++        cpp_dir *before = NULL;
++        cpp_dir **cursor = &heads[marked.chain];
++        while (*cursor && *cursor != marked.path)
++          {
++            before = *cursor;
++            cursor = &(*cursor)->next;
++          }
++        if (*cursor)
++          {
++            *cursor = marked.path->next;
++            if (tails[marked.chain] == marked.path)
++              tails[marked.chain] = before;
++            free_path (marked.path, REASON_QUIET);
++          }
++      }
++  default_paths.clear ();
++
+   /* CPATH and language-dependent environment variables may add to the
+      include chain.  */
+   add_env_var_paths ("CPATH", INC_BRACKET);
+@@ -545,4 +673,3 @@ static void hook_void_charptr_charptr_int (const char *sysroot ATTRIBUTE_UNUSED,
+ #endif
+ 
+ struct target_c_incpath_s target_c_incpath = { TARGET_EXTRA_PRE_INCLUDES, TARGET_EXTRA_INCLUDES };
+-
+diff --git a/gcc/incpath.h b/gcc/incpath.h
+index f7a2b64..5e7ab33 100644
+--- a/gcc/incpath.h
++++ b/gcc/incpath.h
+@@ -30,6 +30,8 @@ enum incpath_kind {
+ 
+ extern void split_quote_chain (void);
+ extern void add_path (char *, incpath_kind, int, bool);
++extern void add_default_system_path (const char *);
++extern void add_default_bracket_path (const char *);
+ extern void register_include_chains (cpp_reader *, const char *,
+ 				     const char *, const char *,
+ 				     int, int, int);
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/common/native-primary-query.patch b/pkgs/development/compilers/gcc/common/native-primary-query.patch
new file mode 100644
index 000000000000..3a591c4bc785
--- /dev/null
+++ b/pkgs/development/compilers/gcc/common/native-primary-query.patch
@@ -0,0 +1,481 @@
+From 0e406cbe0d7b53c4944ffe2c4a14e29794b9a2e1 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 19:14:45 -0700
+Subject: [PATCH] gcc: interpret native invocation frames before conditional
+ policy
+
+Parse raw argument groups once per command, returning only primary operation
+observations for queries. Execute final frames through the native response
+and option decoders, filtering only caller-owned parsed path and machine
+options. Empty optional allow-prefix values grant no path authority.
+
+Keep opaque support-file eligibility separate from automatic native runtime
+libraries: use native spec predicates for the existing invocation-wide
+nostdinc, nostdinc++ and nostdlib compatibility guards.
+
+Preserve the existing option-decoder ABI and defer query subprocess/output
+effects. Requires the shared libiberty response-origin and scratch API.
+The private interface is process-only and supported on Unix hosts.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ gcc/cp/g++spec.cc  |   5 +
+ gcc/gcc.cc         | 322 ++++++++++++++++++++++++++++++++++++++++++++-
+ gcc/gcc.h          |   2 +
+ gcc/opts-common.cc |  24 +++-
+ gcc/opts.h         |   8 ++
+ 5 files changed, 352 insertions(+), 9 deletions(-)
+
+diff --git a/gcc/cp/g++spec.cc b/gcc/cp/g++spec.cc
+index 165a91d..6e9bd91 100644
+--- a/gcc/cp/g++spec.cc
++++ b/gcc/cp/g++spec.cc
+@@ -24,2 +24,7 @@ along with GCC; see the file COPYING3.  If not see
+ #include "opts.h"
++#include "opt-suggestions.h"
++#include "gcc.h"
++
++static const bool registered_cxx_entry ATTRIBUTE_UNUSED
++  = driver_register_cxx_entry ();
+ 
+diff --git a/gcc/gcc.cc b/gcc/gcc.cc
+index 4fd87f2..04ace90 100644
+--- a/gcc/gcc.cc
++++ b/gcc/gcc.cc
+@@ -246,2 +246,227 @@ static int verbose_only_flag;
+ 
++/* Query the primary request with the native driver.
++   The caller supplies inherited FDs and an owned temporary directory.
++   Caller environment values remain visible to specs without modification.
++   Spec reads are retained; subprocesses and caller output effects are not.
++   This is a requested plan, not a prediction of generated-file-dependent
++   user specs.  No option grammar or standard link predicate is copied.  */
++static int primary_operation_fd = -1;
++static bool primary_link_requested;
++static const char *primary_link_policy = "dynamic";
++static bool primary_c_include;
++static bool primary_cxx_include;
++static bool primary_cxx_driver;
++static bool primary_cxx_library;
++
++/* This is a property of the linked language entry, not argv spelling.
++   Zero initialization precedes the language object's registration, which
++   depends on no other dynamically initialized state.  This identity survives
++   driver::finalize.  The private query is one per raw compiler process,
++   not an in-process request API.  */
++bool
++driver_register_cxx_entry ()
++{
++  primary_cxx_driver = true;
++  return true;
++}
++
++/* Each command interprets its raw frame once.  Query observations contain no
++   argv replay; a later execution observes its own response files and hooks.  */
++static bool primary_frame;
++static bool primary_purity;
++static bool primary_no_native;
++static const char *primary_sdk_prefix;
++static vec<const char *> primary_allowed_prefixes;
++static vec<unsigned char> primary_origins;
++
++static bool
++primary_decimal (const char *text, unsigned int *value)
++{
++  if (!*text)
++    return false;
++  unsigned int result = 0;
++  for (; *text; ++text)
++    {
++      if (*text < '0' || *text > '9'
++          || result > (INT_MAX - (unsigned int) (*text - '0')) / 10)
++        return false;
++      result = result * 10 + (*text - '0');
++    }
++  *value = result;
++  return true;
++}
++
++static bool
++read_primary_arguments (int fd, int *argc, char ***argv)
++{
++  std::string input;
++  char buffer[4096];
++  for (;;)
++    {
++      ssize_t size = read (fd, buffer, sizeof buffer);
++      if (size < 0 && errno == EINTR)
++        continue;
++      if (size < 0)
++        {
++          close (fd);
++          return false;
++        }
++      if (size == 0)
++        break;
++      input.append (buffer, size);
++    }
++  if (close (fd) != 0 || input.empty () || input.back () != '\0')
++    return false;
++  char *storage = XNEWVEC (char, input.size ());
++  memcpy (storage, input.data (), input.size ());
++  auto_vec<char *> tokens;
++  for (size_t offset = 0; offset < input.size ();)
++    {
++      tokens.safe_push (storage + offset);
++      offset += strlen (storage + offset) + 1;
++    }
++  if (tokens.length () < 11 || strcmp (tokens[0], "nix-primary-v3")
++      || (strcmp (tokens[1], "0") && strcmp (tokens[1], "1"))
++      || (strcmp (tokens[2], "0") && strcmp (tokens[2], "1"))
++      || *tokens[4])
++    return false;
++  primary_purity = !strcmp (tokens[1], "1");
++  primary_no_native = !strcmp (tokens[2], "1");
++  primary_sdk_prefix = tokens[3];
++  unsigned int counts[6];
++  size_t total = 0;
++  for (unsigned int i = 0; i < 6; ++i)
++    {
++      if (!primary_decimal (tokens[i + 5], &counts[i])
++          || counts[i] >= (size_t) INT_MAX - total)
++        return false;
++      total += counts[i];
++    }
++  /* Target-default components belong to the Clang constructor.  GCC has
++     a configured target and accepts no such component in this interface.  */
++  if (total != tokens.length () - 11 || counts[4])
++    return false;
++  char **combined = XNEWVEC (char *, total + 2);
++  unsigned int length = 0;
++  combined[length++] = (*argv)[0];
++  primary_origins.safe_push (false);
++  unsigned int token = 11;
++  for (unsigned int i = 0; i < 4; ++i)
++    for (unsigned int j = 0; j < counts[i]; ++j, ++token)
++      if (i != 3 || primary_operation_fd < 0 || primary_cxx_driver)
++        {
++          combined[length++] = tokens[token];
++          primary_origins.safe_push (i == 1);
++        }
++  for (unsigned int i = 0; i < counts[5]; ++i)
++    {
++      if (*tokens[token + i])
++        primary_allowed_prefixes.safe_push (tokens[token + i]);
++    }
++  combined[length] = NULL;
++  *argv = combined;
++  *argc = length;
++  return true;
++}
++
++/* Follow replacements in the existing response parser, including nested
++   files and empty expansions, with its one native expansion budget.  */
++static void
++replace_primary_origin (void *, int index, size_t count)
++{
++  unsigned int length = primary_origins.length ();
++  unsigned char origin = primary_origins[index];
++  if (count == 0)
++    {
++      primary_origins.ordered_remove (index);
++      return;
++    }
++  if (count > (size_t) INT_MAX - length + 1)
++    xexit (1);
++  primary_origins.safe_grow (length + count - 1);
++  memmove (primary_origins.address () + index + count,
++           primary_origins.address () + index + 1,
++           (length - index - 1) * sizeof (origin));
++  for (size_t i = 0; i < count; ++i)
++    primary_origins[index + i] = origin;
++}
++
++/* Decode owns option arity and aliasing.  Only the origin of the option
++   token selects caller policy; operands are never scanned as options.  */
++static bool
++keep_primary_option (void *, unsigned int start, unsigned int count,
++                     const cl_decoded_option *option)
++{
++  gcc_assert (start + count <= primary_origins.length ());
++  if (!primary_origins[start] || (option->errors & ~CL_ERR_WRONG_LANG)
++      || option->opt_index >= cl_options_count
++      || cl_options[option->opt_index].cl_reject_driver)
++    return true;
++
++  if (primary_no_native && option->arg
++      && !strcmp (option->arg, "native")
++      && cl_options[option->opt_index].opt_text[1] == 'm')
++    {
++      fprintf (stderr, "warning: Skipping impure flag %s because "
++               "NIX_ENFORCE_NO_NATIVE is set\n",
++               option->orig_option_with_args_text);
++      return false;
++    }
++
++  if (!primary_purity || !option->arg
++      || (option->opt_index != OPT_I && option->opt_index != OPT_L
++          && option->opt_index != OPT_isystem))
++    return true;
++  std::string path = option->arg;
++  if (!path.empty () && path[0] == '/' && *primary_sdk_prefix)
++    {
++      std::string sdk_path = primary_sdk_prefix;
++      sdk_path += '/';
++      sdk_path += path;
++      if (access (sdk_path.c_str (), F_OK) == 0)
++        path = sdk_path;
++    }
++  if (path.empty () || path[0] != '/' || path == "/dev/null")
++    return true;
++  for (unsigned int i = 0; i < primary_allowed_prefixes.length (); ++i)
++    if (startswith (path.c_str (), primary_allowed_prefixes[i]))
++      return true;
++  return false;
++}
++
++static void
++write_primary_token (const char *text)
++{
++  size_t size = strlen (text) + 1;
++  size_t offset = 0;
++  while (offset < size)
++    {
++      ssize_t written = write (primary_operation_fd, text + offset,
++                               size - offset);
++      if (written < 0 && errno == EINTR)
++        continue;
++      if (written <= 0)
++        _exit (1);
++      offset += written;
++    }
++}
++
++static void
++report_primary_operation ()
++{
++  if (primary_operation_fd < 0)
++    return;
++  char result[224];
++  snprintf (result, sizeof result,
++            "version=3\nentry=driver\nrequested_host_link=%d\nc_include=%d\ncxx_include=%d\n"
++            "cxx_personality=%d\ncxx_library=%d\nlink_policy=%s\n",
++            primary_link_requested, primary_c_include, primary_cxx_include,
++            primary_cxx_driver, primary_cxx_library, primary_link_policy);
++  write_primary_token ("nix-primary-v3");
++  write_primary_token (result);
++  if (close (primary_operation_fd) != 0)
++    _exit (1);
++  primary_operation_fd = -1;
++}
++
+ /* Flag indicating how to print command line options of sub-processes.  */
+@@ -2236,3 +2460,5 @@ static char *make_at_file (void)
+ 
+-  if (!save_temps_flag)
++  /* Preserve save-temps as an input to specs, but never write the query's
++     generated response file to a caller-chosen dumpbase or dumpdir.  */
++  if (primary_operation_fd >= 0 || !save_temps_flag)
+     return make_temp_file ("");
+@@ -2720,2 +2946,6 @@ delete_if_ordinary (const char *name)
+ {
++  /* The caller removes the query's private temporary directory.  A spec
++     may mark a pre-existing caller output for deletion: leave it intact.  */
++  if (primary_operation_fd >= 0)
++    return;
+   struct stat st;
+@@ -3272,2 +3502,8 @@ execute (void)
+ 
++  if (primary_operation_fd >= 0)
++    {
++      execution_count++;
++      return 0;
++    }
++
+   if (wrapper_string)
+@@ -4365,2 +4601,5 @@ driver_handle_option (struct gcc_options *opts,
+     case OPT_fdiagnostics_format_:
++      if (primary_operation_fd >= 0)
++        break;
++      else
+ 	{
+@@ -4567,2 +4806,7 @@ driver_handle_option (struct gcc_options *opts,
+     case OPT_time_:
++      if (primary_operation_fd >= 0)
++        {
++          do_save = false;
++          break;
++        }
+       if (report_times_to_file)
+@@ -8282,2 +8526,36 @@ driver::main (int argc, char **argv)
+ 
++  const char *result_fd = env.get ("NIX_CC_PRIMARY_QUERY_FD");
++  const char *args_fd = env.get ("NIX_CC_PRIMARY_ARGS_FD");
++  const char *tmpdir = env.get ("NIX_CC_PRIMARY_TMPDIR");
++  if (result_fd || args_fd || tmpdir)
++    {
++      unsigned int result = 0, input;
++      struct stat directory;
++      if (!args_fd || argc != 1
++          || !primary_decimal (args_fd, &input) || input < 3
++          || (result_fd
++              && (!primary_decimal (result_fd, &result) || result < 3
++                  || result == input || !tmpdir || !*tmpdir
++                  || stat (tmpdir, &directory) != 0
++                  || !S_ISDIR (directory.st_mode)
++                  || access (tmpdir, R_OK | W_OK | X_OK) != 0))
++          || (!result_fd && tmpdir))
++        return 1;
++      if (result_fd)
++        {
++          /* Query scratch is separate from spec-visible caller TMPDIR.
++             Ordinary frame execution retains native temporary selection.  */
++          set_tmpdir (tmpdir);
++          primary_operation_fd = result;
++        }
++      if (::unsetenv ("NIX_CC_PRIMARY_QUERY_FD") != 0
++          || ::unsetenv ("NIX_CC_PRIMARY_ARGS_FD") != 0
++          || ::unsetenv ("NIX_CC_PRIMARY_TMPDIR") != 0
++          || !read_primary_arguments (input, &argc, &argv))
++        return 1;
++      primary_frame = true;
++      if (result_fd)
++        atexit (report_primary_operation);
++    }
++
+   set_progname (argv[0]);
+@@ -8288,2 +8566,25 @@ driver::main (int argc, char **argv)
+   set_up_specs ();
++  if (primary_operation_fd >= 0)
++    {
++      /* Existing spec predicates inspect parsed, language-adjusted and
++         self-spec-adjusted switches; operands are not scanned as options.  */
++      if (do_spec_2 ("%{!nostdinc:c-include} "
++                     "%{!nostdinc:%{!nostdinc++:cxx-include}} "
++                     "%{!nostdlib:cxx-library} "
++                     "%{static-pie:static-pie;static:static}", NULL) < 0)
++        return get_exit_code ();
++      for (unsigned int i = 0; i < argbuf.length (); ++i)
++        {
++          if (!strcmp (argbuf[i], "c-include"))
++            primary_c_include = true;
++          else if (!strcmp (argbuf[i], "cxx-include"))
++            primary_cxx_include = true;
++          else if (!strcmp (argbuf[i], "cxx-library"))
++            primary_cxx_library = true;
++          else if (!strcmp (argbuf[i], "static-pie")
++                   || !strcmp (argbuf[i], "static"))
++            primary_link_policy = !strcmp (argbuf[i], "static-pie")
++                                    ? "static-pie" : "static";
++        }
++    }
+   putenv_COLLECT_AS_OPTIONS (assembler_options);
+@@ -8303,2 +8599,7 @@ driver::main (int argc, char **argv)
+ 
++  /* Help/version subcommands request information, not an output image.  */
++  if (primary_operation_fd >= 0
++      && (print_help_list || print_version || print_subprocess_help))
++    return 0;
++
+   early_exit = prepare_infiles ();
+@@ -8335,3 +8636,6 @@ driver::expand_at_files (int *argc, char ***argv) const
+ 
+-  expandargv (argc, argv);
++  if (primary_frame)
++    expandargv_with_callback (argc, argv, replace_primary_origin, NULL);
++  else
++    expandargv (argc, argv);
+ 
+@@ -8351,5 +8655,9 @@ driver::decode_argv (int argc, const char **argv)
+ 
+-  decode_cmdline_options_to_array (argc, argv,
+-				   CL_DRIVER,
+-				   &decoded_options, &decoded_options_count);
++  if (primary_frame)
++    decode_cmdline_options_to_array_with_callback
++      (argc, argv, CL_DRIVER, &decoded_options, &decoded_options_count,
++       keep_primary_option, NULL);
++  else
++    decode_cmdline_options_to_array (argc, argv, CL_DRIVER,
++                                     &decoded_options, &decoded_options_count);
+ }
+@@ -9115,3 +9423,3 @@ driver::do_spec_on_infiles () const
+ 
+-		  if (compare_files (debug_check_temp_file))
++		  if (primary_operation_fd < 0 && compare_files (debug_check_temp_file))
+ 		    this_file_error = 1;
+@@ -9290,2 +9598,4 @@ driver::maybe_run_linker (const char *argv0) const
+       linker_was_run = (tmp != execution_count);
++      if (primary_operation_fd >= 0)
++        primary_link_requested = linker_was_run;
+     }
+diff --git a/gcc/gcc.h b/gcc/gcc.h
+index 5ba6c9d..9c30e56 100644
+--- a/gcc/gcc.h
++++ b/gcc/gcc.h
+@@ -29,2 +29,4 @@ along with GCC; see the file COPYING3.  If not see
+ 
++bool driver_register_cxx_entry ();
++
+ class driver
+diff --git a/gcc/opts-common.cc b/gcc/opts-common.cc
+index 03b1a79..9cc3ed4 100644
+--- a/gcc/opts-common.cc
++++ b/gcc/opts-common.cc
+@@ -1032,2 +1032,14 @@ decode_cmdline_options_to_array (unsigned int argc, const char **argv,
+ 				 unsigned int *decoded_options_count)
++{
++  decode_cmdline_options_to_array_with_callback
++    (argc, argv, lang_mask, decoded_options, decoded_options_count, NULL, NULL);
++}
++
++void
++decode_cmdline_options_to_array_with_callback
++  (unsigned int argc, const char **argv, unsigned int lang_mask,
++   struct cl_decoded_option **decoded_options,
++   unsigned int *decoded_options_count,
++   bool (*keep) (void *, unsigned int, unsigned int,
++                 const struct cl_decoded_option *), void *data)
+ {
+@@ -1056,2 +1068,3 @@ decode_cmdline_options_to_array (unsigned int argc, const char **argv,
+     {
++      unsigned int start = i;
+       const char *opt = argv[i];
+@@ -1062,3 +1075,4 @@ decode_cmdline_options_to_array (unsigned int argc, const char **argv,
+ 	  generate_option_input_file (opt, &opt_array[num_decoded_options]);
+-	  num_decoded_options++;
++          if (!keep || keep (data, start, 1, &opt_array[num_decoded_options]))
++            num_decoded_options++;
+ 	  n = 1;
+@@ -1110,3 +1124,5 @@ decode_cmdline_options_to_array (unsigned int argc, const char **argv,
+ 					  &opt_array[num_decoded_options]);
+-	      num_decoded_options++;
++              if (!keep || keep (data, start, 1,
++                                  &opt_array[num_decoded_options]))
++                num_decoded_options++;
+ 	    }
+@@ -1119,3 +1135,5 @@ decode_cmdline_options_to_array (unsigned int argc, const char **argv,
+ 				 &opt_array[num_decoded_options]);
+-      num_decoded_options++;
++      if (!keep || keep (data, start, i - start + n,
++                          &opt_array[num_decoded_options]))
++        num_decoded_options++;
+     }
+diff --git a/gcc/opts.h b/gcc/opts.h
+index 382faab..e4d5542 100644
+--- a/gcc/opts.h
++++ b/gcc/opts.h
+@@ -377,2 +377,10 @@ extern void decode_cmdline_options_to_array (unsigned int argc,
+ 					     unsigned int *decoded_options_count);
++/* Native argument provenance consumers may omit a decoded option before
++   pruning.  START and COUNT describe its actual original argv span.  */
++extern void decode_cmdline_options_to_array_with_callback
++  (unsigned int argc, const char **argv, unsigned int lang_mask,
++   struct cl_decoded_option **decoded_options,
++   unsigned int *decoded_options_count,
++   bool (*keep) (void *, unsigned int, unsigned int,
++                 const struct cl_decoded_option *), void *data);
+ extern void init_options_once (void);
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 60eea4f51325..89047dbc797c 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -403,6 +403,9 @@ pipe
           version
           ;
         isGNU = true;
+        nativeDefaultIncludeBinding = if lib.versionAtLeast version "14" then "bundled" else null;
+        nativePrimaryQuery =
+          if hostPlatform.isUnix && lib.versionAtLeast version "14" then "fd-v3-link-policy" else null;
         hardeningUnsupportedFlags =
           optional (
             !(targetPlatform.isLinux && targetPlatform.isx86_64 && targetPlatform.libc == "glibc")
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index ebb734c5e3fe..bace484c5bae 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -77,6 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
       # it. See <https://gcc.gnu.org/PR111527>.
       ./mangle-NIX_STORE-in-__FILE__.patch
 
+      # Let cc-wrapper bind target headers as compiler defaults.  The
+      # -idefaultsystem option also keeps fortify's position among dependency paths
+      # while allowing the frontend to honor forwarded -nostdinc.
+      ../../../common/native-default-includes.patch
+
       # `rs6000/sysv4.h` builds its own `INCLUDE_DEFAULTS` for musl, testing
       # `LOCAL_INCLUDE_DIR` before the `#undef` above is reached, so
       # `/usr/local/include` survives there without this.
@@ -246,7 +251,18 @@ stdenv.mkDerivation (finalAttrs: {
         ];
         hash = "sha256-i+J4B5f+zrXERPqJxwjEm/JHZhDsV6Gmxx/n9+G0shM=";
       })
-    ];
+    ]
+    # Keep the monorepo headers and any locally rebuilt HOST libiberty in sync
+    # with the standalone BUILD archive seeded below.
+    ++ [ ../../../common/libiberty-writeargv-newlines.patch ]
+    ++ lib.optionals stdenv.hostPlatform.isUnix [
+      ../../../common/libiberty-primary-query.patch
+      ../../../common/native-primary-query.patch
+      ../../../patches/15/native-primary-query-effects.patch
+    ]
+    ++ lib.optional (
+      stdenv.hostPlatform.isUnix && lib.versionAtLeast release_version "16"
+    ) ../../../patches/16/native-primary-query-diagnostic-log.patch;
 
   enableParallelBuilding = true;
 
@@ -499,6 +515,8 @@ stdenv.mkDerivation (finalAttrs: {
       langGo
       ;
     isGNU = true;
+    nativeDefaultIncludeBinding = "external";
+    nativePrimaryQuery = if stdenv.hostPlatform.isUnix then "fd-v3-link-policy" else null;
   };
 
   meta = gcc_meta // {
diff --git a/pkgs/development/compilers/gcc/ng/common/libiberty/default.nix b/pkgs/development/compilers/gcc/ng/common/libiberty/default.nix
index 28a099b9f9fb..fb3b99cbbbe2 100644
--- a/pkgs/development/compilers/gcc/ng/common/libiberty/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libiberty/default.nix
@@ -44,12 +44,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  sourceRoot = "${finalAttrs.src.name}/libiberty";
+  sourceRoot = finalAttrs.src.name;
+
+  # Match the split driver's response-origin and explicit scratch API, as well
+  # as collect2's response-file writer. Patch from the shared source root so
+  # include/libiberty.h and the implementation stay together.
+  patches =
+    lib.optionals stdenv.hostPlatform.isUnix [
+      ../../../common/libiberty-primary-query.patch
+    ]
+    ++ lib.optional (lib.versionAtLeast release_version "14") ../../../common/libiberty-writeargv-newlines.patch;
 
   preConfigure = ''
-    mkdir ../../build
-    cd ../../build
-    configureScript=../$sourceRoot/configure
+    mkdir ../build
+    cd ../build
+    configureScript=../$sourceRoot/libiberty/configure
   '';
 
   configureFlags = [
diff --git a/pkgs/development/compilers/gcc/patches/15/native-primary-query-effects.patch b/pkgs/development/compilers/gcc/patches/15/native-primary-query-effects.patch
new file mode 100644
index 000000000000..cca7202c30f0
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/15/native-primary-query-effects.patch
@@ -0,0 +1,38 @@
+From fa647cb4447c155f3531a1d1385b88e6bff24ef4 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 16:36:26 -0700
+Subject: [PATCH] gcc: defer GCC 15 diagnostic and truncate effects in primary
+ query
+
+These driver operations first exist in GCC 15. Keep their guards separate
+from the common GCC 14/15/16 query so all versions retain their native
+diagnostic implementations.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ gcc/gcc.cc | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/gcc/gcc.cc b/gcc/gcc.cc
+index 31ae0fb..5b09474 100644
+--- a/gcc/gcc.cc
++++ b/gcc/gcc.cc
+@@ -4565,2 +4565,4 @@ driver_handle_option (struct gcc_options *opts,
+     case OPT_fdiagnostics_add_output_:
++      if (primary_operation_fd >= 0)
++        break;
+       handle_OPT_fdiagnostics_add_output_ (*opts, *dc, arg, loc);
+@@ -4569,2 +4571,4 @@ driver_handle_option (struct gcc_options *opts,
+     case OPT_fdiagnostics_set_output_:
++      if (primary_operation_fd >= 0)
++        break;
+       handle_OPT_fdiagnostics_set_output_ (*opts, *dc, arg, loc);
+@@ -9563,3 +9567,4 @@ driver::final_actions () const
+ 
+-  if (totruncate_file != NULL && !seen_error ())
++  if (primary_operation_fd < 0
++      && totruncate_file != NULL && !seen_error ())
+     /* Truncate file specified by -truncate.
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/patches/16/cxx23-nostdincxx.patch b/pkgs/development/compilers/gcc/patches/16/cxx23-nostdincxx.patch
new file mode 100644
index 000000000000..7cf8f0cc39ae
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/16/cxx23-nostdincxx.patch
@@ -0,0 +1,45 @@
+From e4afe910bef7d058864e6bc92898371080a8b5c8 Mon Sep 17 00:00:00 2001
+From: Erik Wierich <erik@riscstar.com>
+Date: Fri, 19 Jun 2026 09:49:49 +0000
+Subject: [PATCH] libstdc++: Add -nostdinc++ for c++23 sources
+
+The compiler building libstdc++ must use the library's explicit build-tree
+headers, not its own installed C++ headers. Shared wrapper include guards
+otherwise suppress the actual libc fenv.h when building the std modules.
+
+Unmerged upstream proposal, reproduced against GCC 16.2.0:
+https://gcc.gnu.org/pipermail/gcc-patches/2026-June/720909.html
+This follows the C++17 fix for PR100017.
+
+Signed-off-by: Erik Wierich <erik@riscstar.com>
+---
+ libstdc++-v3/src/c++23/Makefile.am | 2 +-
+ libstdc++-v3/src/c++23/Makefile.in | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/libstdc++-v3/src/c++23/Makefile.am b/libstdc++-v3/src/c++23/Makefile.am
+index 92691c5..873fd56 100644
+--- a/libstdc++-v3/src/c++23/Makefile.am
++++ b/libstdc++-v3/src/c++23/Makefile.am
+@@ -135,7 +135,7 @@ std.compat.o: std.compat.cc std.o
+ # OPTIMIZE_CXXFLAGS on the compile line so that -O2 can be overridden
+ # as the occasion calls for it.
+ AM_CXXFLAGS = \
+-	-std=gnu++23 \
++	-std=gnu++23 -nostdinc++ \
+ 	$(glibcxx_lt_pic_flag) $(glibcxx_compiler_shared_flag) \
+ 	$(XTEMPLATE_FLAGS) $(VTV_CXXFLAGS) \
+ 	$(WARN_CXXFLAGS) $(OPTIMIZE_CXXFLAGS) $(CONFIG_CXXFLAGS) \
+diff --git a/libstdc++-v3/src/c++23/Makefile.in b/libstdc++-v3/src/c++23/Makefile.in
+index 0ce93f8..e0a3a15 100644
+--- a/libstdc++-v3/src/c++23/Makefile.in
++++ b/libstdc++-v3/src/c++23/Makefile.in
+@@ -492,7 +492,7 @@ MODULES_FLAGS = -isystem ${glibcxx_srcdir}/include/backward -fmodules \
+ # OPTIMIZE_CXXFLAGS on the compile line so that -O2 can be overridden
+ # as the occasion calls for it.
+ AM_CXXFLAGS = \
+-	-std=gnu++23 \
++	-std=gnu++23 -nostdinc++ \
+ 	$(glibcxx_lt_pic_flag) $(glibcxx_compiler_shared_flag) \
+ 	$(XTEMPLATE_FLAGS) $(VTV_CXXFLAGS) \
+ 	$(WARN_CXXFLAGS) $(OPTIMIZE_CXXFLAGS) $(CONFIG_CXXFLAGS) \
diff --git a/pkgs/development/compilers/gcc/patches/16/native-primary-query-diagnostic-log.patch b/pkgs/development/compilers/gcc/patches/16/native-primary-query-diagnostic-log.patch
new file mode 100644
index 000000000000..3410504a8710
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/16/native-primary-query-diagnostic-log.patch
@@ -0,0 +1,70 @@
+From 19d70b4a47144e876cd2cb16f5907f76efb1d202 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 16:46:34 -0700
+Subject: [PATCH] gcc: defer diagnostic environment logging during primary
+ query
+
+GCC 16 initializes GCC_DIAGNOSTICS_LOG before parsing driver options.
+Let the query initialize diagnostics without opening that sink. Ordinary
+driver and frontend initialization retains logging by default. Keep the
+environment unchanged so custom specs can still inspect the same value.
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ gcc/diagnostics/context.cc | 5 +++--
+ gcc/diagnostics/context.h  | 2 +-
+ gcc/gcc.cc                 | 2 +-
+ 3 files changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/gcc/diagnostics/context.cc b/gcc/diagnostics/context.cc
+index 98af6ec..3110248 100644
+--- a/gcc/diagnostics/context.cc
++++ b/gcc/diagnostics/context.cc
+@@ -135,7 +135,7 @@ context::set_caret_max_width (int value)
+ /* Initialize the diagnostic message outputting machinery.  */
+ 
+ void
+-context::initialize (int n_opts)
++context::initialize (int n_opts, bool enable_log)
+ {
+   /* Allocate a basic pretty-printer.  Clients will replace this a
+      much more elaborated pretty-printer if they wish.  */
+@@ -225,7 +225,8 @@ context::initialize (int n_opts)
+     }
+   set_text_art_charset (text_art_charset);
+ 
+-  if (const char *name = getenv ("GCC_DIAGNOSTICS_LOG"))
++  if (const char *name
++        = enable_log ? getenv ("GCC_DIAGNOSTICS_LOG") : nullptr)
+     {
+       if (name[0] != '\0')
+ 	{
+diff --git a/gcc/diagnostics/context.h b/gcc/diagnostics/context.h
+index dcfb807..34184ea 100644
+--- a/gcc/diagnostics/context.h
++++ b/gcc/diagnostics/context.h
+@@ -269,7 +269,7 @@ public:
+   typedef void (*set_locations_callback_t) (const context &,
+ 					    diagnostic_info *);
+ 
+-  void initialize (int n_opts);
++  void initialize (int n_opts, bool enable_log = true);
+   void color_init (int value);
+   void urls_init (int value);
+   void set_pretty_printer (std::unique_ptr<pretty_printer> pp);
+diff --git a/gcc/gcc.cc b/gcc/gcc.cc
+index b72cd4d..30584b2 100644
+--- a/gcc/gcc.cc
++++ b/gcc/gcc.cc
+@@ -8638,7 +8638,7 @@ driver::global_initializations ()
+ 
+   gcc_init_libintl ();
+ 
+-  diagnostic_initialize (global_dc, 0);
++  global_dc->initialize (0, primary_operation_fd < 0);
+   diagnostic_color_init (global_dc);
+   diagnostic_urls_init (global_dc);
+   global_dc->push_owned_urlifier (make_gcc_urlifier (0));
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 6b7284111006..82a132b1abce 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -86,6 +86,25 @@ optionals noSysDirs (
     ."${majorVersion}" or [ ]
   )
 )
+# Bind selected header providers through GCC's native default lookup.
+++ optional atLeast14 ../common/native-default-includes.patch
+# Preserve literal newlines when GCC and collect2 exchange response files.
+++ [ ../common/libiberty-writeargv-newlines.patch ]
+# Interpret private invocation frames only on supported compiler hosts.
+++ optionals hostPlatform.isUnix (
+  optional atLeast14 ../common/libiberty-primary-query.patch
+  ++ optional atLeast14 ../common/native-primary-query.patch
+  ++ optional atLeast15 ./15/native-primary-query-effects.patch
+  ++ optional (lib.versionAtLeast version "16") ./16/native-primary-query-diagnostic-log.patch
+)
+# Cross-built libstdc++ uses the existing BUILD-to-TARGET compiler, which must
+# not supply its own C++ headers while compiling the new library.
+++ optional (majorVersion == "16" && !buildIsHost) ./16/cxx23-nostdincxx.patch
+# Share the standalone runtime's full-int UID buffer bound. The no-libc
+# cross compiler disables libgomp.
+++ optional (
+  lib.versionAtLeast version "16" && (hostIsTarget || !withoutTargetLibc)
+) ../ng/16/libgomp/uid-buffer-size.patch
 # Pass CFLAGS on to gnat
 ++ optional langAda ./gnat-cflags-11.patch
 ++
@@ -108,10 +127,6 @@ optionals noSysDirs (
 # LoongArch: fix miscompile of both_non_zero{,_subreg} when operands[0] == operands[2]
 # See https://gcc.gnu.org/bugzilla/show_bug.cgi?id=127153
 ++ optional is16 ./16/loongarch-fix-miscompile-of-both_non_zero.patch
-# Allow room for the sign in libgomp device UIDs; GCC 16 otherwise fails with
-# -Werror=format-truncation when cross-compiling against glibc.
-++ optional is16 ../ng/16/libgomp/uid-buffer-size.patch
-
 ## 2. Patches relevant on specific platforms ####################################
 
 ## AArch64
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 6223f2d93d0c..1fbddae6cc60 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -24,6 +24,12 @@
   # for tests
   libclang,
 }:
+let
+  hasNativeDefaultIncludes =
+    lib.versionAtLeast release_version "19" && lib.versionOlder release_version "24";
+  # The frame uses POSIX descriptors on the compiler's execution platform.
+  hasNativeFrame = hasNativeDefaultIncludes && stdenv.hostPlatform.isUnix;
+in
 stdenv.mkDerivation (
   finalAttrs:
   {
@@ -70,6 +76,31 @@ stdenv.mkDerivation (
       # https://reviews.llvm.org/D51899
       (getVersionFile "clang/gnu-install-dirs.patch")
     ]
+    ++ lib.optionals hasNativeDefaultIncludes [
+      (
+        if lib.versionOlder release_version "22" then
+          ./native-default-options-legacy.patch
+        else
+          ./native-default-options.patch
+      )
+      ./native-default-includes.patch
+    ]
+    ++ lib.optionals hasNativeFrame [
+      ./native-primary-query.patch
+      ./native-forwarded-policy.patch
+      ./native-cl-environment-policy.patch
+      ./native-target-mode.patch
+    ]
+    ++ lib.optional (
+      hasNativeFrame && lib.versionAtLeast release_version "23"
+    ) ./native-immediate-query-23.patch
+    ++ lib.optional (
+      hasNativeFrame && lib.versionOlder release_version "21"
+    ) ./native-primary-query-legacy-api.patch
+    ++ lib.optional (
+      hasNativeFrame && lib.versions.major release_version == "19"
+    ) ./native-primary-query-19-api.patch
+    ++ lib.optional hasNativeFrame ./native-repeatable-inputs.patch
     ++ lib.optionals (lib.versionOlder release_version "20") [
       # https://github.com/llvm/llvm-project/pull/116476
       # prevent clang ignoring warnings / errors for unsuppored
@@ -230,6 +261,8 @@ stdenv.mkDerivation (
       isClang = true;
       langC = true;
       langCC = true;
+      nativePrimaryQuery = if hasNativeFrame then "fd-v3-link-policy" else null;
+      nativeDefaultIncludeBinding = if hasNativeDefaultIncludes then "driver" else null;
       hardeningUnsupportedFlagsByTargetPlatform =
         targetPlatform:
         [ "fortify3" ]
diff --git a/pkgs/development/compilers/llvm/common/clang/native-cl-environment-policy.patch b/pkgs/development/compilers/llvm/common/clang/native-cl-environment-policy.patch
new file mode 100644
index 000000000000..3287391a14b6
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-cl-environment-policy.patch
@@ -0,0 +1,139 @@
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Subject: [PATCH] clang: retain caller ownership through native CL environment
+
+Recognize the driver mode selected by a primary frame before native CL/_CL_
+processing. Preserve their native tokenization and position before/after all
+framed arguments, and apply caller policy to the resulting native stream.
+Keep trusted frame arguments distinct even between these caller groups.
+Preserve CL response line markers through ownership and native /link parsing.
+
+---
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+index c760910..f6b0045 100644
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -240,6 +240,8 @@ static int ExecuteCC1Tool(SmallVectorImpl<const char *> &ArgV,
+ struct PrimarySegments {
+   std::array<SmallVector<const char *, 16>, 4> Args;
+   int CallerDelimiter = -1;
++  SmallVector<bool, 256> CallerOwnership;
++  bool RawCLMode = false, DeferredCLPolicy = false;
+   bool CXX = false, Pure = false, NoNative = false;
+   StringRef SDK, DefaultTarget;
+   SmallVector<const char *, 16> TargetDefaults, AllowedPrefixes;
+@@ -361,6 +363,9 @@ static void filterNativePolicy(SmallVectorImpl<PolicyArgument> &Arguments,
+   };
+   SmallVector<Carrier, 16> Carriers;
+   for (unsigned I = 0; I < Joined.size();) {
++    // CL response-file line boundaries belong to /link's native grammar.
++    // ParseArgs skips these sentinels; ParseOneArg requires a real token.
++    if (!Joined[I]) { ++I; continue; }
+     const unsigned Start = I;
+     auto Argument = getDriverOptTable().ParseOneArg(
+         Raw, I, llvm::opt::Visibility(Visibility));
+@@ -487,8 +492,10 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+     for (unsigned I = 0; I != (IncludeCPP ? 4u : 3u); ++I)
+       llvm::append_range(Raw, Request.Args[I]);
+     StringRef Mode = getDriverMode(Program, ArrayRef(Raw).drop_front());
++    Request.RawCLMode = IsClangCL(Mode);
+     llvm::cl::ExpansionContext Expansion(
+         Allocator, getResponseFileTokenizer(Raw, IsClangCL(Mode)));
++    Expansion.setMarkEOLs(Request.RawCLMode);
+     auto Expanded = Request.Args;
+     if (!IncludeCPP) Expanded[3].clear();
+     auto Expand = [&](unsigned I) {
+@@ -505,7 +512,15 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+     if (Frontend) return false;
+     if (!Expand(0) || !Expand(2) || (IncludeCPP && !Expand(3)))
+       return false;
+-    filterCallerPolicy(Expanded, Request.Pure, Request.NoNative,
++    // Response lexing and CL environment handling use native pre-expansion
++    // mode. Option grammar uses the effective expanded mode, as in the driver.
++    SmallVector<const char *, 256> ExpandedMode{Program};
++    for (const auto &Segment : Expanded) llvm::append_range(ExpandedMode, Segment);
++    Mode = getDriverMode(Program, ArrayRef(ExpandedMode).drop_front());
++    Request.DeferredCLPolicy = Request.RawCLMode || IsClangCL(Mode);
++    // CL environment arguments precede/follow the entire framed command.
++    // Defer policy until those native arguments and their ownership are known.
++    if (!Request.DeferredCLPolicy) filterCallerPolicy(Expanded, Request.Pure, Request.NoNative,
+                        Request.AllowedPrefixes, Request.SDK, Saver,
+                        primaryOptionVisibility(Mode));
+     SmallVector<const char *, 256> Joined{Program};
+@@ -528,6 +543,13 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+     llvm::append_range(Args, Expanded[2]);
+     llvm::append_range(Args, Expanded[3]);
+     llvm::append_range(Args, ArrayRef(Expanded[1]).drop_front(Split));
++    Request.CallerOwnership.assign(Args.size(), false);
++    for (size_t I = 1 + Expanded[0].size();
++         I < 1 + Expanded[0].size() + Split; ++I)
++      Request.CallerOwnership[I] = true;
++    for (size_t I = Args.size() - (Expanded[1].size() - Split);
++         I < Args.size(); ++I)
++      Request.CallerOwnership[I] = true;
+     return Args.size() < 2 || !StringRef(Args[1]).starts_with("-cc1");
+   };
+   bool Frontend;
+@@ -535,6 +557,20 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+   if (Frontend) return true;
+   if (Query) {
+     SmallVector<const char *, 256> Selection(Args.begin(), Args.end());
++    // CL environment mode switches participate in primary personality
++    // selection, before the conditional C++ policy group is inserted once.
++    if (Request.RawCLMode) {
++      if (auto Value = llvm::sys::Process::GetEnv("CL")) {
++        SmallVector<const char *, 8> Options;
++        getCLEnvVarOptions(*Value, Saver, Options);
++        Selection.insert(Selection.begin() + 1, Options.begin(), Options.end());
++      }
++      if (auto Value = llvm::sys::Process::GetEnv("_CL_")) {
++        SmallVector<const char *, 8> Options;
++        getCLEnvVarOptions(*Value, Saver, Options);
++        llvm::append_range(Selection, Options);
++      }
++    }
+     llvm::StringSet<> SelectionStrings;
+     if (const char *Override = ::getenv("CCC_OVERRIDE_OPTIONS"))
+       driver::applyOverrideOptions(Selection, Override, SelectionStrings,
+@@ -601,6 +637,8 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+       (!readPrimarySegments(*PrimaryArgsFD, Saver, Request) ||
+        !preparePrimarySegments(ProgName, Request, A, Args,
+                                PrimaryQueryFD.has_value()))) return 1;
++  if (PrimaryArgsFD)
++    ClangCLMode = Request.RawCLMode;
+   if (PrimaryQueryFD && Args.size() >= 2 &&
+       StringRef(Args[1]).starts_with("-cc1")) {
+     llvm::raw_fd_ostream OS(*PrimaryQueryFD, false);
+@@ -644,6 +685,9 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
+       // Insert right after the program name to prepend to the argument list.
+       Args.insert(Args.begin() + 1, PrependedOpts.begin(), PrependedOpts.end());
++      if (PrimaryArgsFD)
++        Request.CallerOwnership.insert(Request.CallerOwnership.begin() + 1,
++                                      PrependedOpts.size(), true);
+     }
+     // Arguments in "_CL_" are appended.
+     std::optional<std::string> Opt_CL_ = llvm::sys::Process::GetEnv("_CL_");
+@@ -653,9 +697,23 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
+       // Insert at the end of the argument list to append.
+       Args.append(AppendedOpts.begin(), AppendedOpts.end());
++      if (PrimaryArgsFD)
++        Request.CallerOwnership.append(AppendedOpts.size(), true);
+     }
+   }
+ 
++  if (PrimaryArgsFD && Request.DeferredCLPolicy) {
++    SmallVector<PolicyArgument, 256> Owned;
++    for (unsigned I = 0; I != Args.size(); ++I)
++      Owned.push_back({Args[I], Request.CallerOwnership[I], I});
++    filterNativePolicy(Owned, Request.Pure, Request.NoNative,
++                       Request.AllowedPrefixes, Request.SDK, Saver,
++                       primaryOptionVisibility(
++                           getDriverMode(ProgName, ArrayRef(Args).drop_front())));
++    Args.clear();
++    for (const auto &Argument : Owned) Args.push_back(Argument.Text);
++  }
++
+   llvm::StringSet<> SavedStrings;
+   // Handle CCC_OVERRIDE_OPTIONS, used for editing a command line behind the
+   // scenes.
diff --git a/pkgs/development/compilers/llvm/common/clang/native-default-includes.patch b/pkgs/development/compilers/llvm/common/clang/native-default-includes.patch
new file mode 100644
index 000000000000..81abd22e9349
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-default-includes.patch
@@ -0,0 +1,205 @@
+From 6ff7c2fe69d99bdf3c6cfa951d9876c8de27efce Mon Sep 17 00:00:00 2001
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Date: Thu, 8 Oct 2026 16:57:42 -0700
+Subject: [PATCH] clang: bind declared defaults at native header lookup
+ boundaries
+
+Replace ambient libc discovery as a block, leaving native builtin-header
+insertion unchanged. LLVM19-21 append builtin headers after libc on musl;
+Swift's LLVM19 fork adds them before libc on every target instead. Copying
+the former insertion into the bound-provider branch both duplicates the
+latter and refers to a variable outside its scope.
+
+Swift's ordering and related builtin-header adaptations are recorded in:
+https://github.com/swiftlang/llvm-project/commit/0b329781b231092b205b010b0d0a876cedd05675
+
+Keep option declarations separate because LLVM22 moved Options.td into
+clang/Options. Driver.h already includes the matching Options.h, so the
+shared implementation needs no version-specific include or copied driver
+implementation.
+---
+ lib/Driver/ToolChains/BoundIncludes.h | 52 ++++++++++++++++++++
+ lib/Driver/ToolChains/Clang.cpp       |  9 ++++
+ lib/Driver/ToolChains/Gnu.cpp         | 10 ++++
+ lib/Driver/ToolChains/Linux.cpp       | 69 +++++++++++++++------------
+ 4 files changed, 109 insertions(+), 31 deletions(-)
+ create mode 100644 lib/Driver/ToolChains/BoundIncludes.h
+
+diff --git a/lib/Driver/ToolChains/BoundIncludes.h b/lib/Driver/ToolChains/BoundIncludes.h
+new file mode 100644
+index 0000000..b33d610
+--- /dev/null
++++ b/lib/Driver/ToolChains/BoundIncludes.h
+@@ -0,0 +1,52 @@
++// Bind only selected providers; leave job selection and suppression to Clang.
++#ifndef LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_BOUNDINCLUDES_H
++#define LLVM_CLANG_LIB_DRIVER_TOOLCHAINS_BOUNDINCLUDES_H
++
++#include "clang/Basic/DiagnosticDriver.h"
++#include "clang/Driver/Driver.h"
++#include "llvm/ADT/SmallVector.h"
++#include "llvm/ADT/StringRef.h"
++#include "llvm/TargetParser/Triple.h"
++#include "llvm/Option/ArgList.h"
++#include "llvm/Support/MemoryBuffer.h"
++#include <optional>
++#include <string>
++#include <vector>
++
++namespace clang::driver::toolchains {
++// 0 = libc, 1 = libstdc++, 2 = libc++. A present table is total: missing
++// target/family pairs denote no providers, never ambient host discovery.
++inline std::optional<std::vector<std::string>>
++lookupBoundIncludes(const llvm::opt::ArgList &Args, const Driver &D,
++                    const llvm::Triple &Triple, char Family) {
++  const llvm::opt::Arg *A = Args.getLastArg(options::OPT_fdefault_include_map_EQ);
++  if (!A)
++    return std::nullopt;
++  std::vector<std::string> Result;
++  auto Buffer = llvm::MemoryBuffer::getFile(A->getValue());
++  if (!Buffer) {
++    D.Diag(diag::err_drv_invalid_value) << A->getAsString(Args) << "unreadable file";
++    return Result;
++  }
++  llvm::SmallVector<llvm::StringRef> Lines;
++  Buffer.get()->getBuffer().split(Lines, '\n');
++  for (llvm::StringRef Line : Lines) {
++    if (Line.empty())
++      continue;
++    auto [Kind, Rest] = Line.split('\t');
++    auto [Target, Path] = Rest.split('\t');
++    if (Kind.size() != 1 || Kind[0] < '0' || Kind[0] > '2' ||
++        Target.empty() || !Path.starts_with('/') || Path.contains('\t') ||
++        Path.contains('\0')) {
++      D.Diag(diag::err_drv_invalid_value) << A->getAsString(Args)
++                                           << "invalid binding entry";
++      Result.clear();
++      return Result;
++    }
++    if (Kind[0] == Family && llvm::Triple::normalize(Target) == Triple.str())
++      Result.push_back(Path.str());
++  }
++  return Result;
++}
++} // namespace clang::driver::toolchains
++#endif
+diff --git a/lib/Driver/ToolChains/Clang.cpp b/lib/Driver/ToolChains/Clang.cpp
+index 6261332..f259ca9 100644
+--- a/lib/Driver/ToolChains/Clang.cpp
++++ b/lib/Driver/ToolChains/Clang.cpp
+@@ -1041,2 +1041,11 @@ void Clang::AddPreprocessingOptions(Compilation &C, const JobAction &JA,
+       }
++    } else if (A->getOption().matches(options::OPT_idefaultsystem)) {
++      // Keep the default's position among system paths while honoring caller
++      // suppression, unlike an ordinary explicit -isystem path.
++      A->claim();
++      if (!Args.hasArg(options::OPT_nostdinc, options::OPT_nostdlibinc)) {
++        CmdArgs.push_back("-isystem");
++        CmdArgs.push_back(A->getValue());
++      }
++      continue;
+     } else if (A->getOption().matches(options::OPT_isystem_after)) {
+diff --git a/lib/Driver/ToolChains/Gnu.cpp b/lib/Driver/ToolChains/Gnu.cpp
+index f5e2655..735f509 100644
+--- a/lib/Driver/ToolChains/Gnu.cpp
++++ b/lib/Driver/ToolChains/Gnu.cpp
+@@ -9,2 +9,3 @@
+ #include "Gnu.h"
++#include "BoundIncludes.h"
+ #include "Arch/ARM.h"
+@@ -3153,2 +3154,11 @@ void Generic_GCC::AddClangCXXStdlibIncludeArgs(const ArgList &DriverArgs,
+ 
++  const char Family = GetCXXStdlibType(DriverArgs) == ToolChain::CST_Libcxx
++                          ? '2' : '1';
++  if (auto Paths = lookupBoundIncludes(DriverArgs, getDriver(), getTriple(),
++                                       Family)) {
++    for (const std::string &Path : *Paths)
++      addSystemInclude(DriverArgs, CC1Args, Path);
++    return;
++  }
++
+   switch (GetCXXStdlibType(DriverArgs)) {
+diff --git a/lib/Driver/ToolChains/Linux.cpp b/lib/Driver/ToolChains/Linux.cpp
+index 8ac8d4e..f364314 100644
+--- a/lib/Driver/ToolChains/Linux.cpp
++++ b/lib/Driver/ToolChains/Linux.cpp
+@@ -9,2 +9,3 @@
+ #include "Linux.h"
++#include "BoundIncludes.h"
+ #include "Arch/ARM.h"
+@@ -647,38 +648,44 @@ void Linux::AddClangSystemIncludeArgs(const ArgList &DriverArgs,
+ 
+-  // LOCAL_INCLUDE_DIR
+-  addSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/usr/local/include"));
+-  // TOOL_INCLUDE_DIR
+-  AddMultilibIncludeArgs(DriverArgs, CC1Args);
+-
+-  // Check for configure-time C include directories.
+-  StringRef CIncludeDirs(C_INCLUDE_DIRS);
+-  if (CIncludeDirs != "") {
+-    SmallVector<StringRef, 5> dirs;
+-    CIncludeDirs.split(dirs, ":");
+-    for (StringRef dir : dirs) {
+-      StringRef Prefix =
+-          llvm::sys::path::is_absolute(dir) ? "" : StringRef(SysRoot);
+-      addExternCSystemInclude(DriverArgs, CC1Args, Prefix + dir);
++  // Bind libc providers without changing the native builtin-header order.
++  if (auto Paths = lookupBoundIncludes(DriverArgs, D, getTriple(), '0')) {
++    for (const std::string &Path : *Paths)
++      addExternCSystemInclude(DriverArgs, CC1Args, Path);
++  } else {
++    // LOCAL_INCLUDE_DIR
++    addSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/usr/local/include"));
++    // TOOL_INCLUDE_DIR
++    AddMultilibIncludeArgs(DriverArgs, CC1Args);
++
++    // Check for configure-time C include directories.
++    StringRef CIncludeDirs(C_INCLUDE_DIRS);
++    if (CIncludeDirs != "") {
++      SmallVector<StringRef, 5> dirs;
++      CIncludeDirs.split(dirs, ":");
++      for (StringRef dir : dirs) {
++        StringRef Prefix =
++            llvm::sys::path::is_absolute(dir) ? "" : StringRef(SysRoot);
++        addExternCSystemInclude(DriverArgs, CC1Args, Prefix + dir);
++      }
++      return;
+     }
+-    return;
+-  }
+ 
+-  // On systems using multiarch and Android, add /usr/include/$triple before
+-  // /usr/include.
+-  std::string MultiarchIncludeDir = getMultiarchTriple(D, getTriple(), SysRoot);
+-  if (!MultiarchIncludeDir.empty() &&
+-      D.getVFS().exists(concat(SysRoot, "/usr/include", MultiarchIncludeDir)))
+-    addExternCSystemInclude(
+-        DriverArgs, CC1Args,
+-        concat(SysRoot, "/usr/include", MultiarchIncludeDir));
++    // On systems using multiarch and Android, add /usr/include/$triple before
++    // /usr/include.
++    std::string MultiarchIncludeDir = getMultiarchTriple(D, getTriple(), SysRoot);
++    if (!MultiarchIncludeDir.empty() &&
++        D.getVFS().exists(concat(SysRoot, "/usr/include", MultiarchIncludeDir)))
++      addExternCSystemInclude(
++          DriverArgs, CC1Args,
++          concat(SysRoot, "/usr/include", MultiarchIncludeDir));
+ 
+-  if (getTriple().getOS() == llvm::Triple::RTEMS)
+-    return;
++    if (getTriple().getOS() == llvm::Triple::RTEMS)
++      return;
+ 
+-  // Add an include of '/include' directly. This isn't provided by default by
+-  // system GCCs, but is often used with cross-compiling GCCs, and harmless to
+-  // add even when Clang is acting as-if it were a system compiler.
+-  addExternCSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/include"));
++    // Add an include of '/include' directly. This isn't provided by default by
++    // system GCCs, but is often used with cross-compiling GCCs, and harmless to
++    // add even when Clang is acting as-if it were a system compiler.
++    addExternCSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/include"));
+ 
+-  addExternCSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/usr/include"));
++    addExternCSystemInclude(DriverArgs, CC1Args, concat(SysRoot, "/usr/include"));
++  }
+ 
diff --git a/pkgs/development/compilers/llvm/common/clang/native-default-options-legacy.patch b/pkgs/development/compilers/llvm/common/clang/native-default-options-legacy.patch
new file mode 100644
index 000000000000..3ded5c0ebe0f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-default-options-legacy.patch
@@ -0,0 +1,25 @@
+From cc5ef60371641b0daebf769e163f171521b1f671 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 16:57:42 -0700
+Subject: [PATCH] driver: declare native default-header binding options
+
+Assisted-by: Codex (gpt-6-sol)
+Assisted-by: Codex (gpt-6-astra)
+---
+ include/clang/Driver/Options.td | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/include/clang/Driver/Options.td b/include/clang/Driver/Options.td
+index 958d0d0..e92f0df 100644
+--- a/include/clang/Driver/Options.td
++++ b/include/clang/Driver/Options.td
+@@ -1765,2 +1765,9 @@ def fprofile_instr_use_EQ : Joined<["-"], "fprofile-instr-use=">,
+     HelpText<"Use instrumentation data for profile-guided optimization">;
++def fdefault_include_map_EQ : Joined<["-"], "fdefault-include-map=">,
++    Group<f_Group>, Flags<[NoArgumentUnused]>, Visibility<[ClangOption, CLOption, DXCOption, FlangOption]>,
++    MetaVarName<"<file>">,
++    HelpText<"Bind selected target C++ and libc default headers from <file>">;
++def idefaultsystem : JoinedOrSeparate<["-"], "idefaultsystem">,
++  Group<clang_i_Group>, Visibility<[ClangOption, CLOption, DXCOption, FlangOption]>,
++  HelpText<"Add a suppressible toolchain default at this system include position">;
+ def fprofile_remapping_file_EQ : Joined<["-"], "fprofile-remapping-file=">,
diff --git a/pkgs/development/compilers/llvm/common/clang/native-default-options.patch b/pkgs/development/compilers/llvm/common/clang/native-default-options.patch
new file mode 100644
index 000000000000..69659044a7d4
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-default-options.patch
@@ -0,0 +1,25 @@
+From 9821e744e1f363f5d7fba0120ec9e16bdce3933b Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 16:57:42 -0700
+Subject: [PATCH] driver: declare native default-header binding options
+
+Assisted-by: Codex (gpt-6-sol)
+Assisted-by: Codex (gpt-6-astra)
+---
+ include/clang/Options/Options.td | 7 +++++++
+ 1 file changed, 7 insertions(+)
+
+diff --git a/include/clang/Options/Options.td b/include/clang/Options/Options.td
+index b2b8dc5..842ff5d 100644
+--- a/include/clang/Options/Options.td
++++ b/include/clang/Options/Options.td
+@@ -1804,2 +1804,9 @@ def fprofile_instr_use_EQ : Joined<["-"], "fprofile-instr-use=">,
+     HelpText<"Use instrumentation data for profile-guided optimization">;
++def fdefault_include_map_EQ : Joined<["-"], "fdefault-include-map=">,
++    Group<f_Group>, Flags<[NoArgumentUnused]>, Visibility<[ClangOption, CLOption, DXCOption, FlangOption]>,
++    MetaVarName<"<file>">,
++    HelpText<"Bind selected target C++ and libc default headers from <file>">;
++def idefaultsystem : JoinedOrSeparate<["-"], "idefaultsystem">,
++  Group<clang_i_Group>, Visibility<[ClangOption, CLOption, DXCOption, FlangOption]>,
++  HelpText<"Add a suppressible toolchain default at this system include position">;
+ def fprofile_remapping_file_EQ : Joined<["-"], "fprofile-remapping-file=">,
diff --git a/pkgs/development/compilers/llvm/common/clang/native-forwarded-policy.patch b/pkgs/development/compilers/llvm/common/clang/native-forwarded-policy.patch
new file mode 100644
index 000000000000..64594de20ce4
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-forwarded-policy.patch
@@ -0,0 +1,262 @@
+From 8fb60bb010f98dc5b38ce2e263e37ec1dcf52285 Mon Sep 17 00:00:00 2001
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Subject: [PATCH] clang: preserve driver modes and caller-owned forwarded policy
+
+Let the native driver validate every supported mode, and use its option
+visibility when parsing CL, DXC and Flang arguments. Keep response expansion
+in the selected mode instead of rejecting otherwise valid CL invocations.
+
+Apply caller purity and no-native policy to scoped Xarch options and the
+native argument streams built by Xclang, Xpreprocessor, Wp, Xclangas and
+/clang:. Retain ownership through each carrier, including option operands
+and comma-joined payloads, without reclassifying toolchain policy as caller
+input. Parse each destination's complete native stream so separate carriers
+can supply an option and its operand without promoting operand text.
+
+---
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+index f123185..a3fa31d 100644
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -292,17 +292,30 @@ static bool readPrimarySegments(unsigned FD, llvm::StringSaver &Saver,
+   return Rest.empty();
+ }
+ 
+-// Apply caller policy using native option ownership and consumed spans.
+-static void filterCallerPolicy(
+-    std::array<SmallVector<const char *, 16>, 4> &Segments,
++// Interpret each forwarding channel with its destination's native option
++// grammar. Keep ownership with the original option, including its operands;
++// an option-shaped macro value or path must never become a policy option.
++struct PolicyArgument {
++  const char *Text;
++  bool Caller;
++  unsigned Source;
++};
++
++static unsigned primaryOptionVisibility(StringRef Mode) {
++  if (Mode == "cl") return options::CLOption;
++  if (Mode == "dxc") return options::DXCOption;
++  if (Mode == "flang") return options::FlangOption;
++  return options::ClangOption;
++}
++
++static void filterNativePolicy(SmallVectorImpl<PolicyArgument> &Arguments,
+     bool Pure, bool NoNative, ArrayRef<const char *> AllowedPrefixes,
+-    StringRef SDK, unsigned Visibility = options::ClangOption) {
+-  if (!Pure && !NoNative) return;
++    StringRef SDK, llvm::StringSaver &Saver, unsigned Visibility) {
++  if (Arguments.empty() || (!Pure && !NoNative)) return;
+   SmallVector<const char *, 256> Joined;
+-  for (const auto &Segment : Segments) llvm::append_range(Joined, Segment);
++  for (const auto &Argument : Arguments) Joined.push_back(Argument.Text);
+   llvm::opt::InputArgList Raw(Joined.data(), Joined.data() + Joined.size());
+   SmallVector<bool, 256> Keep(Joined.size(), true);
+-  const unsigned Begin = Segments[0].size(), End = Begin + Segments[1].size();
+   auto BadPath = [&](StringRef Path) {
+     SmallString<256> SDKPath;
+     if (!SDK.empty()) {
+@@ -316,46 +329,131 @@ static void filterCallerPolicy(
+       return !Prefix.empty() && Path.starts_with(Prefix);
+     });
+   };
+-  for (unsigned I = 0; I < Joined.size();) {
+-    const unsigned Start = I;
+-    auto Arg = getDriverOptTable().ParseOneArg(
+-        Raw, I, llvm::opt::Visibility(Visibility));
+-    if (!Arg || Start < Begin || Start >= End) continue;
+-    const auto &Option = Arg->getOption();
+-    bool Drop = Pure && (Option.matches(options::OPT_I) ||
+-                        Option.matches(options::OPT_L) ||
+-                        Option.matches(options::OPT_isystem)) &&
+-                BadPath(Arg->getValue());
++  auto DropOption = [&](const Arg &Argument) {
++    const auto &Option = Argument.getOption();
++    bool Drop = Pure && Argument.getNumValues() &&
++                (Option.matches(options::OPT_I) ||
++                 Option.matches(options::OPT_L) ||
++                 Option.matches(options::OPT_isystem)) &&
++                BadPath(Argument.getValue());
+     const bool Native = NoNative && Option.matches(options::OPT_m_Group) &&
+-                        Arg->getNumValues() == 1 &&
+-                        StringRef(Arg->getValue()) == "native";
++                        Argument.getNumValues() == 1 &&
++                        StringRef(Argument.getValue()) == "native";
+     if (Native)
+-      llvm::errs() << "warning: Skipping impure flag " << Arg->getAsString(Raw)
++      llvm::errs() << "warning: Skipping impure flag " << Argument.getAsString(Raw)
+                    << " because NIX_ENFORCE_NO_NATIVE is set\n";
+     else if (Drop) {
+       int Debug = 0;
+       if (const char *Value = ::getenv("NIX_DEBUG"))
+         if (StringRef(Value).getAsInteger(10, Debug)) Debug = 0;
+-      if (Debug >= 1) llvm::errs() << "skipping impure path " << Arg->getValue() << '\n';
++      if (Debug >= 1) llvm::errs() << "skipping impure path " << Argument.getValue() << '\n';
++    }
++    return Drop || Native;
++  };
++  // Xclang, preprocessor forwarding, Xclangas, and CL's /clang: each
++  // construct a distinct native argument stream. Options may consume values
++  // supplied by another carrier, so parse the whole stream in native order.
++  std::array<SmallVector<PolicyArgument, 16>, 4> Forwarded;
++  struct Carrier {
++    unsigned Begin, End, Stream;
++    bool Comma, Joined;
++    SmallVector<const char *, 8> Original;
++  };
++  SmallVector<Carrier, 16> Carriers;
++  for (unsigned I = 0; I < Joined.size();) {
++    const unsigned Start = I;
++    auto Argument = getDriverOptTable().ParseOneArg(
++        Raw, I, llvm::opt::Visibility(Visibility));
++    if (!Argument) continue;
++    const auto &Option = Argument->getOption();
++    const bool Caller = Arguments[Start].Caller;
++    bool Drop = Caller && DropOption(*Argument);
++    if (Option.matches(options::OPT_Xarch_host) ||
++        Option.matches(options::OPT_Xarch_device) ||
++        Option.matches(options::OPT_Xarch__)) {
++      // Native Xarch translation permits exactly one non-driver option. Do
++      // not consume another carrier as a missing operand or mask its error.
++      const unsigned Value = Option.matches(options::OPT_Xarch__) ? 1 : 0;
++      const char *Payload = Argument->getValue(Value);
++      llvm::opt::InputArgList Scoped(&Payload, &Payload + 1);
++      unsigned Next = 0;
++      auto ScopedArgument = getDriverOptTable().ParseOneArg(
++          Scoped, Next, llvm::opt::Visibility(options::ClangOption));
++      if (Caller && ScopedArgument && Next == 1 &&
++          !ScopedArgument->getOption().hasFlag(options::NoXarchOption))
++        Drop |= DropOption(*ScopedArgument);
+     }
+-    Drop |= Native;
+-    if (Drop)
++    if (Drop) {
+       for (unsigned J = Start; J < std::min<unsigned>(I, Joined.size()); ++J)
+         Keep[J] = false;
++      continue;
++    }
++    unsigned Stream;
++    if (Option.matches(options::OPT_Xclang)) Stream = 0;
++    else if (Option.matches(options::OPT_Xpreprocessor) ||
++             Option.matches(options::OPT_Wp_COMMA)) Stream = 1;
++    else if (Option.getName() == "Xclangas") Stream = 2;
++    else if (Option.matches(options::OPT__SLASH_clang)) Stream = 3;
++    else continue;
++    SmallVector<const char *, 8> Values;
++    for (const char *Value : Argument->getValues()) {
++      const char *Saved = Saver.save(Value).data();
++      Values.push_back(Saved);
++      Forwarded[Stream].push_back({Saved, Caller, Start});
++    }
++    Carriers.push_back({Start, I, Stream,
++        Option.matches(options::OPT_Wp_COMMA),
++        Option.matches(options::OPT__SLASH_clang), std::move(Values)});
+   }
+-  unsigned Offset = 0;
+-  for (auto &Segment : Segments) {
+-    SmallVector<const char *, 16> Kept;
+-    for (const char *Token : Segment)
+-      if (Keep[Offset++]) Kept.push_back(Token);
+-    Segment = std::move(Kept);
++  for (unsigned Stream = 0; Stream != Forwarded.size(); ++Stream)
++    filterNativePolicy(Forwarded[Stream], Pure, NoNative, AllowedPrefixes,
++                       SDK, Saver, Stream == 3 ? options::ClangOption
++                                  : Stream == 2 ? options::CC1AsOption
++                                                : options::CC1Option);
++  for (const auto &Carrier : Carriers) {
++    SmallVector<const char *, 8> Values;
++    for (const auto &Value : Forwarded[Carrier.Stream])
++      if (Value.Source == Carrier.Begin) Values.push_back(Value.Text);
++    if (Values == Carrier.Original) continue;
++    if (Values.empty()) {
++      for (unsigned J = Carrier.Begin; J < Carrier.End; ++J) Keep[J] = false;
++    } else if (Carrier.Comma) {
++      std::string Replacement = "-Wp";
++      for (const char *Value : Values) { Replacement += ','; Replacement += Value; }
++      Arguments[Carrier.Begin].Text = Saver.save(Replacement).data();
++    } else if (Carrier.Joined) {
++      Arguments[Carrier.Begin].Text = Saver.save(
++          std::string("/clang:") + Values.front()).data();
++    } else {
++      Arguments[Carrier.Begin + 1].Text = Values.front();
++    }
+   }
++  SmallVector<PolicyArgument, 256> Kept;
++  for (unsigned I = 0; I != Arguments.size(); ++I)
++    if (Keep[I]) Kept.push_back(Arguments[I]);
++  Arguments.assign(Kept.begin(), Kept.end());
++}
++
++static void filterCallerPolicy(
++    std::array<SmallVector<const char *, 16>, 4> &Segments,
++    bool Pure, bool NoNative, ArrayRef<const char *> AllowedPrefixes,
++    StringRef SDK, llvm::StringSaver &Saver,
++    unsigned Visibility = options::ClangOption) {
++  SmallVector<PolicyArgument, 256> Arguments;
++  for (unsigned I = 0; I != Segments.size(); ++I)
++    for (const char *Text : Segments[I]) Arguments.push_back({Text, I == 1, I});
++  filterNativePolicy(Arguments, Pure, NoNative, AllowedPrefixes, SDK, Saver,
++                     Visibility);
++  for (auto &Segment : Segments) Segment.clear();
++  for (const auto &Argument : Arguments)
++    Segments[Argument.Source].push_back(Argument.Text);
+ }
+ 
+ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request,
+                                    llvm::BumpPtrAllocator &Allocator,
+                                    SmallVectorImpl<const char *> &Args,
+                                    bool Query) {
++  llvm::StringSaver Saver(Allocator);
+   // Frontend entry has standalone caller semantics and ignores all policy.
+   // This first pass observes only the native entry, not full option validity.
+   SmallVector<const char *, 256> Caller{Program};
+@@ -375,7 +473,7 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+     Frontend[1].assign(Caller.begin() + 2, Caller.end());
+     if (StringRef(Caller[1]) == "-cc1" || StringRef(Caller[1]) == "-cc1as")
+       filterCallerPolicy(Frontend, Request.Pure, Request.NoNative,
+-                         Request.AllowedPrefixes, Request.SDK,
++                         Request.AllowedPrefixes, Request.SDK, Saver,
+                          StringRef(Caller[1]) == "-cc1" ? options::CC1Option
+                                                        : options::CC1AsOption);
+     Args.assign({Program, Caller[1]});
+@@ -405,18 +503,17 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+     Frontend = !Expanded[1].empty() &&
+                StringRef(Expanded[1][0]).starts_with("-cc1");
+     if (Frontend) return false;
+-    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
+-      return false;
+     if (!Expand(0) || !Expand(2) || (IncludeCPP && !Expand(3)))
+       return false;
+     filterCallerPolicy(Expanded, Request.Pure, Request.NoNative,
+-                       Request.AllowedPrefixes, Request.SDK);
++                       Request.AllowedPrefixes, Request.SDK, Saver,
++                       primaryOptionVisibility(Mode));
+     SmallVector<const char *, 256> Joined{Program};
+     for (unsigned I = 0; I != 4; ++I)
+       llvm::append_range(Joined, Expanded[I]);
+     unsigned MissingIndex, MissingCount;
+     auto Parsed = getDriverOptTable().ParseArgs(ArrayRef(Joined).drop_front(),
+-        MissingIndex, MissingCount, llvm::opt::Visibility(options::ClangOption));
++        MissingIndex, MissingCount, llvm::opt::Visibility(primaryOptionVisibility(Mode)));
+     Request.CallerDelimiter = -1;
+     if (Arg *Delimiter = Parsed.getLastArg(options::OPT__DASH_DASH)) {
+       unsigned Index = Delimiter->getIndex(), Begin = Expanded[0].size();
+@@ -443,8 +540,6 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+       driver::applyOverrideOptions(Selection, Override, SelectionStrings,
+                                    "CCC_OVERRIDE_OPTIONS", nullptr);
+     StringRef Mode = getDriverMode(Program, ArrayRef(Selection).drop_front());
+-    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
+-      return false;
+     Request.CXX = Mode == "g++";
+     if (Request.CXX && !Request.Args[3].empty() &&
+         !Interpret(true, Frontend)) return false;
+@@ -565,9 +660,3 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+   }
+ 
+-  if (PrimaryArgsFD) {
+-    StringRef Mode = getDriverMode(ProgName, ArrayRef(Args).drop_front());
+-    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
+-      return 1;
+-  }
+-
+   std::string Path = GetExecutablePath(ToolContext.Path, CanonicalPrefixes);
diff --git a/pkgs/development/compilers/llvm/common/clang/native-immediate-query-23.patch b/pkgs/development/compilers/llvm/common/clang/native-immediate-query-23.patch
new file mode 100644
index 000000000000..3987e01daf10
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-immediate-query-23.patch
@@ -0,0 +1,20 @@
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Subject: [PATCH] clang: retain query-only handling for SSAF listings
+
+LLVM 23 adds immediate SSAF listing actions. Keep their native predicates and
+combined-option behavior, returning query metadata before their output effects.
+
+Assisted-by: Codex
+
+--- a/lib/Driver/Driver.cpp
++++ b/lib/Driver/Driver.cpp
+@@ -2602,3 +2602,4 @@
+   if (ListExtractors || ListFormats) {
++    if (PrimaryQueryFD) return false;
+     if (ListExtractors)
+       ssaf::printAvailableTUSummaryExtractors(llvm::outs());
+@@ -2610,3 +2611,4 @@
+   if (C.getArgs().hasArg(options::OPT__ssaf_list_formats)) {
++    if (PrimaryQueryFD) return false;
+     ssaf::printAvailableFormats(llvm::outs());
+     return false;
diff --git a/pkgs/development/compilers/llvm/common/clang/native-primary-query-19-api.patch b/pkgs/development/compilers/llvm/common/clang/native-primary-query-19-api.patch
new file mode 100644
index 000000000000..801a64046c56
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-primary-query-19-api.patch
@@ -0,0 +1,42 @@
+From a3199020f114a2b1471c75f48a56540f2f50d941 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 20:40:12 -0700
+Subject: [PATCH] clang: allow native default arguments with LLVM 19 helper
+
+The common wrapper frame appends parsed target defaults using the
+two-argument helper interface available in LLVM 20 and later. LLVM 19
+and the Swift 6.2.4 LLVM fork retain an explicit BaseArg parameter.
+
+Default that parameter to nullptr for the new caller, preserving the
+existing explicit BaseArg arguments used by native configuration and
+/clang: processing. Normalize the older driver construction so framed
+configuration reads can use the shared filesystem guard. Scope this adapter
+to LLVM 19 releases.
+---
+ lib/Driver/Driver.cpp   | 2 +-
+ tools/driver/driver.cpp | 4 +++-
+ 2 files changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp
+index f9dc8ab..ff0b833 100644
+--- a/lib/Driver/Driver.cpp
++++ b/lib/Driver/Driver.cpp
+@@ -985,7 +985,7 @@ void Driver::CreateOffloadingDeviceToolChains(Compilation &C,
+ }
+ 
+ static void appendOneArg(InputArgList &Args, const Arg *Opt,
+-                         const Arg *BaseArg) {
++                         const Arg *BaseArg = nullptr) {
+   // The args for config files or /clang: flags belong to different InputArgList
+   // objects than Args. This copies an Arg from one of those other InputArgLists
+   // to the ownership of Args.
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -744,3 +744,5 @@
+-  Driver TheDriver(Path, llvm::sys::getDefaultTargetTriple(), Diags);
++  auto VFS = llvm::vfs::getRealFileSystem();
++  Driver TheDriver(Path, llvm::sys::getDefaultTargetTriple(), Diags,
++                   /*Title=*/"clang LLVM compiler", VFS);
+   auto TargetAndMode = ToolChain::getTargetAndModeFromProgramName(ProgName);
+   TheDriver.setTargetAndMode(TargetAndMode);
diff --git a/pkgs/development/compilers/llvm/common/clang/native-primary-query-legacy-api.patch b/pkgs/development/compilers/llvm/common/clang/native-primary-query-legacy-api.patch
new file mode 100644
index 000000000000..b8e003926de6
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-primary-query-legacy-api.patch
@@ -0,0 +1,18 @@
+From 52da51dff5d9e545cd98771948444c69435a54a1 Mon Sep 17 00:00:00 2001
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Date: Thu, 8 Oct 2026 19:23:32 -0700
+Subject: [PATCH] driver: use release-native override helper arity
+
+---
+ tools/driver/driver.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+index e6c3e96..7e32999 100644
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -443,3 +443,3 @@ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request
+       driver::applyOverrideOptions(Selection, Override, SelectionStrings,
+-                                   "CCC_OVERRIDE_OPTIONS", nullptr);
++                                   nullptr);
+     StringRef Mode = getDriverMode(Program, ArrayRef(Selection).drop_front());
diff --git a/pkgs/development/compilers/llvm/common/clang/native-primary-query.patch b/pkgs/development/compilers/llvm/common/clang/native-primary-query.patch
new file mode 100644
index 000000000000..f3cf9a548e7f
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-primary-query.patch
@@ -0,0 +1,615 @@
+From f0c0426e4c764d3045f5f66df405b2fb3d6e226f Mon Sep 17 00:00:00 2001
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Date: Thu, 8 Oct 2026 18:45:27 -0700
+Subject: [PATCH] clang: interpret wrapper frames using native argument
+ ownership
+
+Keep raw conditional argument groups separate until native response expansion
+and option parsing. A provisional caller-only frontend probe may only reject
+a request after expansion has established its stable leading frontend token.
+Otherwise the combined driver grammar owns response errors.
+
+Observe invocation-wide compatibility guards for opaque wrapper support
+files. These are distinct from native per-job implicit header/library use:
+only nostdlib suppresses the opaque C++ link group, while native toolchains
+retain ownership of nodefaultlibs, nostdlib++ and Xarch resource behavior.
+
+Immediate requests use the native handler's predicates and precedence. Queries
+return from the selected action before output or toolchain effects.
+
+Configured machine/ABI defaults use native Xarch_host translation unless the
+merged target/config request names a different target. Mode options such as
+-m32 keep them silently. Preprocessing retains the configured target.
+---
+diff --git a/include/clang/Driver/Driver.h b/include/clang/Driver/Driver.h
+index d9e328f..48ec702 100644
+--- a/include/clang/Driver/Driver.h
++++ b/include/clang/Driver/Driver.h
+@@ -23,2 +23,3 @@
+ #include "llvm/ADT/ArrayRef.h"
++#include "llvm/Support/CommandLine.h"
+ #include "llvm/ADT/STLFunctionalExtras.h"
+@@ -349,2 +350,6 @@ private:
+ public:
++  enum class HostLinkDisposition { None, Image, Archive };
++  HostLinkDisposition getHostLinkDisposition(llvm::opt::DerivedArgList &Args,
++      const llvm::opt::InputArgList &InputArgs, types::ID InputType) const;
++
+   // getFinalPhase - Determine which compilation mode we are in and record
+@@ -847,2 +853,7 @@ public:
+   static bool getDefaultModuleCachePath(SmallVectorImpl<char> &Result);
++
++  std::optional<unsigned> PrimaryQueryFD;
++  SmallVector<const char *, 16> NativeTargetDefaults;
++  std::string NativeDefaultTarget;
++  bool PrimaryCXX = false;
+ };
+@@ -872,2 +883,5 @@ bool IsClangCL(StringRef DriverMode);
+ /// \param FS Filesystem to use when expanding files.
++llvm::cl::TokenizerCallback getResponseFileTokenizer(
++    ArrayRef<const char *> Args, bool ClangCLMode);
++
+ llvm::Error expandResponseFiles(SmallVectorImpl<const char *> &Args,
+diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp
+index 55748c0..90cc887 100644
+--- a/lib/Driver/Driver.cpp
++++ b/lib/Driver/Driver.cpp
+@@ -1490,2 +1490,7 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+ 
++  // Bind the configured default before native CLI/configuration discovery.
++  // Preprocessor-only requests need the same target context as compilation.
++  if (!NativeDefaultTarget.empty())
++    TargetTriple = NativeDefaultTarget;
++
+   // FIXME: What are we going to do with -V and -b?
+@@ -1512,2 +1517,35 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+ 
++  // Configured defaults yield only to an explicitly requested target. Mode
++  // options such as -m32 select a variant of the configured target and keep
++  // them, as the wrapper's own -target prefix did.
++  if (!NativeDefaultTarget.empty()) {
++    llvm::Triple Expected(llvm::Triple::normalize(NativeDefaultTarget));
++    llvm::Triple Requested = Expected;
++    if (const Arg *A = Args.getLastArg(options::OPT_target))
++      Requested = llvm::Triple(llvm::Triple::normalize(A->getValue()));
++    if (Expected.isMacOSX()) Expected.setOS(llvm::Triple::MacOSX);
++    if (Requested.isMacOSX()) Requested.setOS(llvm::Triple::MacOSX);
++    if (Expected == Requested) {
++      bool DefaultsError = false;
++      SmallVector<const char *, 32> HostDefaults;
++      for (const char *Flag : NativeTargetDefaults) {
++        HostDefaults.push_back("-Xarch_host");
++        HostDefaults.push_back(Flag);
++      }
++      InputArgList Defaults = ParseArgStrings(HostDefaults,
++          /*UseDriverMode=*/false, DefaultsError);
++      ContainsError |= DefaultsError;
++      for (auto *A : Args) appendOneArg(Defaults, A);
++      Args = std::move(Defaults);
++    } else if (!PrimaryQueryFD) {
++      int Suppress = 0;
++      if (const char *Value = ::getenv("NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING"))
++        if (StringRef(Value).getAsInteger(10, Suppress)) Suppress = 0;
++      if (Suppress < 1)
++        llvm::errs() << "warning: configured target defaults omitted for "
++                     << Requested.str() << " (configured "
++                     << NativeDefaultTarget << ")\n";
++    }
++  }
++
+   // In CL mode, look for any pass-through arguments
+@@ -1539,3 +1577,4 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+   // Check for missing include directories.
+-  if (!Diags.isIgnored(diag::warn_missing_include_dirs, SourceLocation())) {
++  if (!PrimaryQueryFD &&
++      !Diags.isIgnored(diag::warn_missing_include_dirs, SourceLocation())) {
+     for (auto IncludeDir : Args.getAllArgValues(options::OPT_I_Group)) {
+@@ -1694,4 +1733,5 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+   // Remove existing compilation database so that each job can append to it.
+-  if (Arg *A = Args.getLastArg(options::OPT_MJ))
+-    llvm::sys::fs::remove(A->getValue());
++  if (!PrimaryQueryFD)
++    if (Arg *A = Args.getLastArg(options::OPT_MJ))
++      llvm::sys::fs::remove(A->getValue());
+ 
+@@ -1814,4 +1854,27 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+ 
+-  if (!HandleImmediateArgs(*C))
++  bool QueryFDText = PrimaryQueryFD.has_value();
++  auto EmitQuery = [&](bool Link) {
++    llvm::raw_fd_ostream OS(*PrimaryQueryFD, false);
++    // These guard opaque wrapper groups, not native per-job resources.
++    const auto &Args = C->getArgs();
++    OS << "nix-primary-v3" << '\0';
++    OS << "version=3\nentry=driver\nrequested_host_link=" << Link
++       << "\nc_include=" << !Args.hasArg(options::OPT_nostdinc)
++       << "\ncxx_include=" << !Args.hasArg(options::OPT_nostdinc, options::OPT_nostdincxx)
++       << "\ncxx_personality=" << PrimaryCXX
++       << "\ncxx_library=" << !Args.hasArg(options::OPT_nostdlib)
++       << "\nlink_policy="
++       << (Args.hasArg(options::OPT_static_pie) ? "static-pie"
++           : Args.hasArg(options::OPT_static) ? "static" : "dynamic") << "\n";
++    OS << '\0';
++    OS.flush();
++    if (OS.has_error()) {
++      OS.clear_error();
++      C->setContainsError();
++    }
++  };
++  if (!HandleImmediateArgs(*C)) {
++    if (QueryFDText) EmitQuery(false);
+     return C;
++  }
+ 
+@@ -1830,2 +1891,12 @@ Compilation *Driver::BuildCompilation(ArrayRef<const char *> ArgList) {
+ 
++  if (QueryFDText) {
++    if (Inputs.empty() && !SuppressMissingInputWarning)
++      Diag(diag::err_drv_no_input_files);
++    bool Link = false;
++    for (const auto &Input : Inputs)
++      Link |= getHostLinkDisposition(C->getArgs(), C->getInputArgs(), Input.first) == HostLinkDisposition::Image;
++    EmitQuery(Link);
++    return C;
++  }
++
+   // Populate the tool chains for the offloading devices, if any.
+@@ -2438,2 +2511,3 @@
+   if (C.getArgs().hasArg(options::OPT_dumpmachine)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << C.getDefaultToolChain().getTripleString() << '\n';
+@@ -2443,2 +2517,3 @@
+   if (C.getArgs().hasArg(options::OPT_dumpversion)) {
++    if (PrimaryQueryFD) return false;
+     // Since -dumpversion is only implemented for pedantic GCC compatibility, we
+@@ -2450,2 +2525,3 @@
+   if (C.getArgs().hasArg(options::OPT__print_diagnostic_categories)) {
++    if (PrimaryQueryFD) return false;
+     PrintDiagnosticCategories(llvm::outs());
+@@ -2456,2 +2532,3 @@
+       C.getArgs().hasArg(options::OPT__help_hidden)) {
++    if (PrimaryQueryFD) return false;
+     PrintHelp(C.getArgs().hasArg(options::OPT__help_hidden));
+@@ -2461,2 +2538,3 @@
+   if (C.getArgs().hasArg(options::OPT__version)) {
++    if (PrimaryQueryFD) return false;
+     // Follow gcc behavior and use stdout for --version and stderr for -v.
+@@ -2471,3 +2549,3 @@
+       C.getArgs().hasArg(options::OPT_print_enabled_extensions)) {
+-    PrintVersion(C, llvm::errs());
++    if (!PrimaryQueryFD) PrintVersion(C, llvm::errs());
+     SuppressMissingInputWarning = true;
+@@ -2475,3 +2553,3 @@
+ 
+-  if (C.getArgs().hasArg(options::OPT_v)) {
++  if (!PrimaryQueryFD && C.getArgs().hasArg(options::OPT_v)) {
+     if (!SystemConfigDir.empty())
+@@ -2486,3 +2564,3 @@
+ 
+-  if (C.getArgs().hasArg(options::OPT_v))
++  if (!PrimaryQueryFD && C.getArgs().hasArg(options::OPT_v))
+     TC.printVerboseInfo(llvm::errs());
+@@ -2490,2 +2568,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_resource_dir)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << ResourceDir << '\n';
+@@ -2495,2 +2574,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_search_dirs)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << "programs: =";
+@@ -2529,2 +2609,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_std_module_manifest_path)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << GetStdModuleManifestPath(C, C.getDefaultToolChain())
+@@ -2535,2 +2616,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_runtime_dir)) {
++    if (PrimaryQueryFD) return false;
+     if (std::optional<std::string> RuntimePath = TC.getRuntimePath())
+@@ -2543,2 +2625,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_diagnostic_options)) {
++    if (PrimaryQueryFD) return false;
+     std::vector<std::string> Flags = DiagnosticIDs::getDiagnosticFlags();
+@@ -2552,2 +2635,3 @@
+   if (Arg *A = C.getArgs().getLastArg(options::OPT_print_file_name_EQ)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << GetFilePath(A->getValue(), TC) << "\n";
+@@ -2557,2 +2641,3 @@
+   if (Arg *A = C.getArgs().getLastArg(options::OPT_print_prog_name_EQ)) {
++    if (PrimaryQueryFD) return false;
+     StringRef ProgName = A->getValue();
+@@ -2568,2 +2653,3 @@
+   if (Arg *A = C.getArgs().getLastArg(options::OPT_autocomplete)) {
++    if (PrimaryQueryFD) return false;
+     StringRef PassedFlags = A->getValue();
+@@ -2574,2 +2660,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_libgcc_file_name)) {
++    if (PrimaryQueryFD) return false;
+     ToolChain::RuntimeLibType RLT = TC.GetRuntimeLibType(C.getArgs());
+@@ -2597,2 +2684,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_multi_lib)) {
++    if (PrimaryQueryFD) return false;
+     for (const Multilib &Multilib : TC.getMultilibs())
+@@ -2604,2 +2692,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_multi_flags)) {
++    if (PrimaryQueryFD) return false;
+     Multilib::flags_list ArgFlags = TC.getMultilibFlags(C.getArgs());
+@@ -2615,2 +2704,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_multi_directory)) {
++    if (PrimaryQueryFD) return false;
+     for (const Multilib &Multilib : TC.getSelectedMultilibs()) {
+@@ -2628,2 +2718,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_target_triple)) {
++    if (PrimaryQueryFD) return false;
+     llvm::outs() << TC.getTripleString() << "\n";
+@@ -2633,2 +2724,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_effective_triple)) {
++    if (PrimaryQueryFD) return false;
+     const llvm::Triple Triple(TC.ComputeEffectiveClangTriple(C.getArgs()));
+@@ -2639,2 +2731,3 @@
+   if (C.getArgs().hasArg(options::OPT_print_targets)) {
++    if (PrimaryQueryFD) return false;
+     llvm::TargetRegistry::printRegisteredTargetsForVersion(llvm::outs());
+@@ -4419,2 +4542,13 @@ void Driver::handleArguments(Compilation &C, DerivedArgList &Args,
+ 
++Driver::HostLinkDisposition
++Driver::getHostLinkDisposition(DerivedArgList &Args,
++                               const InputArgList &InputArgs, types::ID InputType) const {
++  const auto Phases = types::getCompilationPhases(*this, Args, InputType);
++  if (Phases.empty() || Phases.back() != phases::Link || offloadDeviceOnly() ||
++      (InputArgs.hasArg(options::OPT_hip_link) && InputArgs.hasArg(options::OPT_emit_llvm)))
++    return HostLinkDisposition::None;
++  return ShouldEmitStaticLibrary(Args) ? HostLinkDisposition::Archive
++                                     : HostLinkDisposition::Image;
++}
++
+ void Driver::BuildActions(Compilation &C, DerivedArgList &Args,
+@@ -4493,5 +4627,3 @@ void Driver::BuildActions(Compilation &C, DerivedArgList &Args,
+         // bitcode or compiling only for the offload device
+-        if (!(C.getInputArgs().hasArg(options::OPT_hip_link) &&
+-              (C.getInputArgs().hasArg(options::OPT_emit_llvm))) &&
+-            !offloadDeviceOnly())
++        if (getHostLinkDisposition(Args, C.getInputArgs(), InputType) != HostLinkDisposition::None)
+           LinkerInputs.push_back(Current);
+@@ -7167,2 +7299,21 @@ bool driver::IsClangCL(StringRef DriverMode) { return DriverMode == "cl"; }
+ 
++llvm::cl::TokenizerCallback driver::getResponseFileTokenizer(
++    ArrayRef<const char *> Args, bool ClangCLMode) {
++  enum { Default, POSIX, Windows } RSPQuoting = Default;
++  for (const char *F : Args) {
++    if (strcmp(F, "--rsp-quoting=posix") == 0)
++      RSPQuoting = POSIX;
++    else if (strcmp(F, "--rsp-quoting=windows") == 0)
++      RSPQuoting = Windows;
++  }
++
++  llvm::cl::TokenizerCallback Tokenizer;
++  if (RSPQuoting == Windows || (RSPQuoting == Default && ClangCLMode))
++    Tokenizer = &llvm::cl::TokenizeWindowsCommandLine;
++  else
++    Tokenizer = &llvm::cl::TokenizeGNUCommandLine;
++
++  return Tokenizer;
++}
++
+ llvm::Error driver::expandResponseFiles(SmallVectorImpl<const char *> &Args,
+@@ -7178,10 +7329,2 @@ llvm::Error driver::expandResponseFiles(SmallVectorImpl<const char *> &Args,
+   // response files written by clang will tokenize the same way in either mode.
+-  enum { Default, POSIX, Windows } RSPQuoting = Default;
+-  for (const char *F : Args) {
+-    if (strcmp(F, "--rsp-quoting=posix") == 0)
+-      RSPQuoting = POSIX;
+-    else if (strcmp(F, "--rsp-quoting=windows") == 0)
+-      RSPQuoting = Windows;
+-  }
+-
+   // Determines whether we want nullptr markers in Args to indicate response
+@@ -7191,7 +7334,3 @@ llvm::Error driver::expandResponseFiles(SmallVectorImpl<const char *> &Args,
+ 
+-  llvm::cl::TokenizerCallback Tokenizer;
+-  if (RSPQuoting == Windows || (RSPQuoting == Default && ClangCLMode))
+-    Tokenizer = &llvm::cl::TokenizeWindowsCommandLine;
+-  else
+-    Tokenizer = &llvm::cl::TokenizeGNUCommandLine;
++  auto Tokenizer = getResponseFileTokenizer(Args, ClangCLMode);
+ 
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+index 9ed8d4e..f123185 100644
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -30,2 +30,3 @@
+ #include "llvm/ADT/SmallVector.h"
++#include "llvm/ADT/ScopeExit.h"
+ #include "llvm/ADT/StringSet.h"
+@@ -53,2 +54,5 @@
+ #include <memory>
++#include <array>
++#include <unistd.h>
++#include <cerrno>
+ #include <optional>
+@@ -235,3 +239,238 @@ static int ExecuteCC1Tool(SmallVectorImpl<const char *> &ArgV,
+ 
++struct PrimarySegments {
++  std::array<SmallVector<const char *, 16>, 4> Args;
++  int CallerDelimiter = -1;
++  bool CXX = false, Pure = false, NoNative = false;
++  StringRef SDK, DefaultTarget;
++  SmallVector<const char *, 16> TargetDefaults, AllowedPrefixes;
++};
++
++static bool readPrimarySegments(unsigned FD, llvm::StringSaver &Saver,
++                                PrimarySegments &Request) {
++  auto Close = llvm::make_scope_exit([&] { ::close(FD); });
++  std::string Bytes;
++  char Buffer[4096];
++  while (true) {
++    ssize_t Count = ::read(FD, Buffer, sizeof(Buffer));
++    if (Count < 0 && errno == EINTR) continue;
++    if (Count < 0) return false;
++    if (!Count) break;
++    Bytes.append(Buffer, Count);
++  }
++  StringRef Rest(Bytes);
++  auto Token = [&]() -> std::optional<StringRef> {
++    size_t End = Rest.find('\0');
++    if (End == StringRef::npos) return std::nullopt;
++    StringRef Value = Rest.take_front(End);
++    Rest = Rest.drop_front(End + 1);
++    return Value;
++  };
++  auto Magic = Token();
++  if (!Magic || *Magic != "nix-primary-v3") return false;
++  auto Pure = Token(), NoNative = Token(), SDK = Token(), Target = Token();
++  if (!Pure || !NoNative || !SDK || !Target ||
++      (*Pure != "0" && *Pure != "1") ||
++      (*NoNative != "0" && *NoNative != "1")) return false;
++  Request.Pure = *Pure == "1";
++  Request.NoNative = *NoNative == "1";
++  Request.SDK = Saver.save(*SDK);
++  Request.DefaultTarget = Saver.save(*Target);
++  std::array<SmallVector<const char *, 16> *, 6> Groups{
++      &Request.Args[0], &Request.Args[1], &Request.Args[2], &Request.Args[3],
++      &Request.TargetDefaults, &Request.AllowedPrefixes};
++  std::array<unsigned, 6> Counts;
++  for (auto &Count : Counts) {
++    auto Value = Token();
++    if (!Value || Value->empty() || Value->getAsInteger(10, Count)) return false;
++  }
++  for (unsigned I = 0; I != 6; ++I)
++    for (unsigned J = 0; J != Counts[I]; ++J) {
++      auto Value = Token();
++      if (!Value) return false;
++      Groups[I]->push_back(Saver.save(*Value).data());
++    }
++  return Rest.empty();
++}
++
++// Apply caller policy using native option ownership and consumed spans.
++static void filterCallerPolicy(
++    std::array<SmallVector<const char *, 16>, 4> &Segments,
++    bool Pure, bool NoNative, ArrayRef<const char *> AllowedPrefixes,
++    StringRef SDK, unsigned Visibility = options::ClangOption) {
++  if (!Pure && !NoNative) return;
++  SmallVector<const char *, 256> Joined;
++  for (const auto &Segment : Segments) llvm::append_range(Joined, Segment);
++  llvm::opt::InputArgList Raw(Joined.data(), Joined.data() + Joined.size());
++  SmallVector<bool, 256> Keep(Joined.size(), true);
++  const unsigned Begin = Segments[0].size(), End = Begin + Segments[1].size();
++  auto BadPath = [&](StringRef Path) {
++    SmallString<256> SDKPath;
++    if (!SDK.empty()) {
++      SDKPath = SDK;
++      SDKPath += '/';
++      SDKPath += Path;
++      if (llvm::sys::fs::exists(SDKPath)) Path = SDKPath;
++    }
++    if (!Path.starts_with("/") || Path == "/dev/null") return false;
++    return llvm::none_of(AllowedPrefixes, [&](StringRef Prefix) {
++      return !Prefix.empty() && Path.starts_with(Prefix);
++    });
++  };
++  for (unsigned I = 0; I < Joined.size();) {
++    const unsigned Start = I;
++    auto Arg = getDriverOptTable().ParseOneArg(
++        Raw, I, llvm::opt::Visibility(Visibility));
++    if (!Arg || Start < Begin || Start >= End) continue;
++    const auto &Option = Arg->getOption();
++    bool Drop = Pure && (Option.matches(options::OPT_I) ||
++                        Option.matches(options::OPT_L) ||
++                        Option.matches(options::OPT_isystem)) &&
++                BadPath(Arg->getValue());
++    const bool Native = NoNative && Option.matches(options::OPT_m_Group) &&
++                        Arg->getNumValues() == 1 &&
++                        StringRef(Arg->getValue()) == "native";
++    if (Native)
++      llvm::errs() << "warning: Skipping impure flag " << Arg->getAsString(Raw)
++                   << " because NIX_ENFORCE_NO_NATIVE is set\n";
++    else if (Drop) {
++      int Debug = 0;
++      if (const char *Value = ::getenv("NIX_DEBUG"))
++        if (StringRef(Value).getAsInteger(10, Debug)) Debug = 0;
++      if (Debug >= 1) llvm::errs() << "skipping impure path " << Arg->getValue() << '\n';
++    }
++    Drop |= Native;
++    if (Drop)
++      for (unsigned J = Start; J < std::min<unsigned>(I, Joined.size()); ++J)
++        Keep[J] = false;
++  }
++  unsigned Offset = 0;
++  for (auto &Segment : Segments) {
++    SmallVector<const char *, 16> Kept;
++    for (const char *Token : Segment)
++      if (Keep[Offset++]) Kept.push_back(Token);
++    Segment = std::move(Kept);
++  }
++}
++
++static bool preparePrimarySegments(const char *Program, PrimarySegments &Request,
++                                   llvm::BumpPtrAllocator &Allocator,
++                                   SmallVectorImpl<const char *> &Args,
++                                   bool Query) {
++  // Frontend entry has standalone caller semantics and ignores all policy.
++  // This first pass observes only the native entry, not full option validity.
++  SmallVector<const char *, 256> Caller{Program};
++  llvm::append_range(Caller, Request.Args[1]);
++  auto CallerMode = getDriverMode(Program, ArrayRef(Caller).drop_front());
++  if (auto Error = expandResponseFiles(Caller, IsClangCL(CallerMode), Allocator)) {
++    // Native expansion never changes an already visited leading token.
++    // A known frontend owns its error; otherwise this was only a probe.
++    if (Caller.size() > 1 && StringRef(Caller[1]).starts_with("-cc1")) {
++      llvm::errs() << toString(std::move(Error)) << '\n';
++      return false;
++    }
++    consumeError(std::move(Error));
++  }
++  if (Caller.size() > 1 && StringRef(Caller[1]).starts_with("-cc1")) {
++    std::array<SmallVector<const char *, 16>, 4> Frontend;
++    Frontend[1].assign(Caller.begin() + 2, Caller.end());
++    if (StringRef(Caller[1]) == "-cc1" || StringRef(Caller[1]) == "-cc1as")
++      filterCallerPolicy(Frontend, Request.Pure, Request.NoNative,
++                         Request.AllowedPrefixes, Request.SDK,
++                         StringRef(Caller[1]) == "-cc1" ? options::CC1Option
++                                                       : options::CC1AsOption);
++    Args.assign({Program, Caller[1]});
++    llvm::append_range(Args, Frontend[1]);
++    return true;
++  }
++  // Driver interpretation starts from raw syntax; expanded caller tokens never
++  // become the lexical context for another interpretation.
++  auto Interpret = [&](bool IncludeCPP, bool &Frontend) {
++    SmallVector<const char *, 256> Raw{Program};
++    for (unsigned I = 0; I != (IncludeCPP ? 4u : 3u); ++I)
++      llvm::append_range(Raw, Request.Args[I]);
++    StringRef Mode = getDriverMode(Program, ArrayRef(Raw).drop_front());
++    llvm::cl::ExpansionContext Expansion(
++        Allocator, getResponseFileTokenizer(Raw, IsClangCL(Mode)));
++    auto Expanded = Request.Args;
++    if (!IncludeCPP) Expanded[3].clear();
++    auto Expand = [&](unsigned I) {
++      if (auto Error = Expansion.expandResponseFiles(Expanded[I])) {
++        llvm::errs() << toString(std::move(Error)) << '\n';
++        return false;
++      }
++      return true;
++    };
++    // A policy-selected lexer may not create a new frontend entry.
++    if (!Expand(1)) return false;
++    Frontend = !Expanded[1].empty() &&
++               StringRef(Expanded[1][0]).starts_with("-cc1");
++    if (Frontend) return false;
++    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
++      return false;
++    if (!Expand(0) || !Expand(2) || (IncludeCPP && !Expand(3)))
++      return false;
++    filterCallerPolicy(Expanded, Request.Pure, Request.NoNative,
++                       Request.AllowedPrefixes, Request.SDK);
++    SmallVector<const char *, 256> Joined{Program};
++    for (unsigned I = 0; I != 4; ++I)
++      llvm::append_range(Joined, Expanded[I]);
++    unsigned MissingIndex, MissingCount;
++    auto Parsed = getDriverOptTable().ParseArgs(ArrayRef(Joined).drop_front(),
++        MissingIndex, MissingCount, llvm::opt::Visibility(options::ClangOption));
++    Request.CallerDelimiter = -1;
++    if (Arg *Delimiter = Parsed.getLastArg(options::OPT__DASH_DASH)) {
++      unsigned Index = Delimiter->getIndex(), Begin = Expanded[0].size();
++      if (Index >= Begin && Index < Begin + Expanded[1].size())
++        Request.CallerDelimiter = Index - Begin;
++    }
++    size_t Split = Request.CallerDelimiter < 0 ? Expanded[1].size()
++                                              : Request.CallerDelimiter;
++    Args.assign({Program});
++    llvm::append_range(Args, Expanded[0]);
++    llvm::append_range(Args, ArrayRef(Expanded[1]).take_front(Split));
++    llvm::append_range(Args, Expanded[2]);
++    llvm::append_range(Args, Expanded[3]);
++    llvm::append_range(Args, ArrayRef(Expanded[1]).drop_front(Split));
++    return Args.size() < 2 || !StringRef(Args[1]).starts_with("-cc1");
++  };
++  bool Frontend;
++  if (!Interpret(!Query, Frontend)) return false;
++  if (Frontend) return true;
++  if (Query) {
++    SmallVector<const char *, 256> Selection(Args.begin(), Args.end());
++    llvm::StringSet<> SelectionStrings;
++    if (const char *Override = ::getenv("CCC_OVERRIDE_OPTIONS"))
++      driver::applyOverrideOptions(Selection, Override, SelectionStrings,
++                                   "CCC_OVERRIDE_OPTIONS", nullptr);
++    StringRef Mode = getDriverMode(Program, ArrayRef(Selection).drop_front());
++    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
++      return false;
++    Request.CXX = Mode == "g++";
++    if (Request.CXX && !Request.Args[3].empty() &&
++        !Interpret(true, Frontend)) return false;
++  }
++  return true;
++}
++
++
+ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
++  ::unsetenv("NIX_CC_PRIMARY_TMPDIR");
++  std::optional<unsigned> PrimaryQueryFD;
++  if (const char *Text = ::getenv("NIX_CC_PRIMARY_QUERY_FD")) {
++    int FD;
++    bool Invalid = StringRef(Text).getAsInteger(10, FD) || FD < 3;
++    ::unsetenv("NIX_CC_PRIMARY_QUERY_FD");
++    if (Invalid) return 1;
++    PrimaryQueryFD = FD;
++  }
++  std::optional<unsigned> PrimaryArgsFD;
++  if (const char *Text = ::getenv("NIX_CC_PRIMARY_ARGS_FD")) {
++    int FD;
++    bool Invalid = StringRef(Text).getAsInteger(10, FD) || FD < 3;
++    ::unsetenv("NIX_CC_PRIMARY_ARGS_FD");
++    if (Invalid || (PrimaryQueryFD && FD == *PrimaryQueryFD)) return 1;
++    PrimaryArgsFD = FD;
++  }
++  if ((PrimaryArgsFD || PrimaryQueryFD) && (!PrimaryArgsFD || Argc != 1)) return 1;
++  PrimarySegments Request;
+   noteBottomOfStack();
+@@ -261,2 +500,20 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
++  if (PrimaryArgsFD &&
++      (!readPrimarySegments(*PrimaryArgsFD, Saver, Request) ||
++       !preparePrimarySegments(ProgName, Request, A, Args,
++                               PrimaryQueryFD.has_value()))) return 1;
++  if (PrimaryQueryFD && Args.size() >= 2 &&
++      StringRef(Args[1]).starts_with("-cc1")) {
++    llvm::raw_fd_ostream OS(*PrimaryQueryFD, false);
++    OS << "nix-primary-v3" << '\0';
++    OS << "version=3\nentry=frontend\nrequested_host_link=0\n"
++          "c_include=0\ncxx_include=0\ncxx_personality=0\ncxx_library=0\n"
++          "link_policy=dynamic\n";
++    OS << '\0';
++    OS.flush();
++    bool Failed = OS.has_error();
++    OS.clear_error();
++    return Failed;
++  }
++
+   // Handle -cc1 integrated tools.
+@@ -310,2 +566,8 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
++  if (PrimaryArgsFD) {
++    StringRef Mode = getDriverMode(ProgName, ArrayRef(Args).drop_front());
++    if (!Mode.empty() && Mode != "gcc" && Mode != "g++" && Mode != "cpp")
++      return 1;
++  }
++
+   std::string Path = GetExecutablePath(ToolContext.Path, CanonicalPrefixes);
+@@ -337,3 +599,3 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
+-  if (!DiagOpts->DiagnosticSerializationFile.empty()) {
++  if (!PrimaryQueryFD && !DiagOpts->DiagnosticSerializationFile.empty()) {
+     auto SerializedConsumer =
+@@ -375,4 +637,12 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+ 
++  TheDriver.PrimaryQueryFD = PrimaryQueryFD;
++  if (PrimaryQueryFD) TheDriver.setCheckInputsExist(false);
++  TheDriver.NativeDefaultTarget = Request.DefaultTarget.str();
++  TheDriver.NativeTargetDefaults = Request.TargetDefaults;
++  TheDriver.PrimaryCXX = Request.CXX;
+   std::unique_ptr<Compilation> C(TheDriver.BuildCompilation(Args));
+ 
++  if (PrimaryQueryFD)
++    return !C || C->containsError() || Diags.hasErrorOccurred();
++
+   Driver::ReproLevel ReproLevel = Driver::ReproLevel::OnCrash;
diff --git a/pkgs/development/compilers/llvm/common/clang/native-repeatable-inputs.patch b/pkgs/development/compilers/llvm/common/clang/native-repeatable-inputs.patch
new file mode 100644
index 000000000000..83c36ba9290d
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-repeatable-inputs.patch
@@ -0,0 +1,119 @@
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Subject: [PATCH] clang: bound repeatable input checks to driver preparation
+
+Driver framing rereads response/configuration inputs and initial toolchain
+metadata. Refuse nonregular inputs before opening them during preparation,
+allowing the empty null device. Queries retain that filesystem throughout.
+Final immediate actions and job construction use the original filesystem:
+their one-time reads must not inherit a preparation-only restriction.
+Frontend/source reads stay native. A speculative probe's resource error
+remains speculative; the selected native lexer still owns its diagnostics.
+
+Assisted-by: Codex
+
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -237,6 +237,39 @@
+   return 1;
+ }
+ 
++// A framed invocation interprets response/configuration inputs more than once.
++// Refuse streams before opening: a query must not consume a FIFO or stdin that
++// a later interpretation would then block on or observe as empty. Keep this
++// filesystem local to driver preparation; actual frontend/source reads stay native.
++class PrimaryInputFileSystem final : public llvm::vfs::ProxyFileSystem {
++  class InputCategory final : public std::error_category {
++  public:
++    const char *name() const noexcept override { return "nix-primary-input"; }
++    std::string message(int) const override {
++      return "Nix compiler framing requires a repeatable regular "
++             "response/configuration file";
++    }
++  };
++
++public:
++  PrimaryInputFileSystem()
++      : ProxyFileSystem(llvm::vfs::getRealFileSystem()) {}
++
++  llvm::ErrorOr<std::unique_ptr<llvm::vfs::File>>
++  openFileForRead(const llvm::Twine &Path) override {
++    auto Status = status(Path);
++    if (Status && !Status->isRegularFile()) {
++      // /dev/null and its aliases are repeatable empty inputs.
++      auto Null = status("/dev/null");
++      if (!Null || Status->getUniqueID() != Null->getUniqueID()) {
++        static InputCategory Category;
++        return std::error_code(1, Category);
++      }
++    }
++    return ProxyFileSystem::openFileForRead(Path);
++  }
++};
++
+ struct PrimarySegments {
+   std::array<SmallVector<const char *, 16>, 4> Args;
+   int CallerDelimiter = -1;
+@@ -457,14 +490,14 @@
+ static bool preparePrimarySegments(const char *Program, PrimarySegments &Request,
+                                    llvm::BumpPtrAllocator &Allocator,
+                                    SmallVectorImpl<const char *> &Args,
+-                                   bool Query) {
++                                   bool Query, llvm::vfs::FileSystem *FS) {
+   llvm::StringSaver Saver(Allocator);
+   // Frontend entry has standalone caller semantics and ignores all policy.
+   // This first pass observes only the native entry, not full option validity.
+   SmallVector<const char *, 256> Caller{Program};
+   llvm::append_range(Caller, Request.Args[1]);
+   auto CallerMode = getDriverMode(Program, ArrayRef(Caller).drop_front());
+-  if (auto Error = expandResponseFiles(Caller, IsClangCL(CallerMode), Allocator)) {
++  if (auto Error = expandResponseFiles(Caller, IsClangCL(CallerMode), Allocator, FS)) {
+     // Native expansion never changes an already visited leading token.
+     // A known frontend owns its error; otherwise this was only a probe.
+     if (Caller.size() > 1 && StringRef(Caller[1]).starts_with("-cc1")) {
+@@ -495,6 +528,7 @@
+     Request.RawCLMode = IsClangCL(Mode);
+     llvm::cl::ExpansionContext Expansion(
+         Allocator, getResponseFileTokenizer(Raw, IsClangCL(Mode)));
++    Expansion.setVFS(FS);
+     Expansion.setMarkEOLs(Request.RawCLMode);
+     auto Expanded = Request.Args;
+     if (!IncludeCPP) Expanded[3].clear();
+@@ -603,6 +637,8 @@
+     PrimaryArgsFD = FD;
+   }
+   if ((PrimaryArgsFD || PrimaryQueryFD) && (!PrimaryArgsFD || Argc != 1)) return 1;
++  llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem> PrimaryFS;
++  if (PrimaryArgsFD) PrimaryFS = new PrimaryInputFileSystem;
+   PrimarySegments Request;
+   noteBottomOfStack();
+   llvm::setBugReportMsg("PLEASE submit a bug report to " BUG_REPORT_URL
+@@ -632,7 +668,7 @@
+   if (PrimaryArgsFD &&
+       (!readPrimarySegments(*PrimaryArgsFD, Saver, Request) ||
+        !preparePrimarySegments(ProgName, Request, A, Args,
+-                               PrimaryQueryFD.has_value()))) return 1;
++                               PrimaryQueryFD.has_value(), PrimaryFS.get()))) return 1;
+   if (PrimaryArgsFD)
+     ClangCLMode = Request.RawCLMode;
+   if (PrimaryQueryFD && Args.size() >= 2 &&
+@@ -756,3 +792,4 @@
+   Driver TheDriver(Path, llvm::sys::getDefaultTargetTriple(), Diags,
+-                   /*Title=*/"clang LLVM compiler", VFS);
++                   /*Title=*/"clang LLVM compiler", PrimaryFS ? PrimaryFS : VFS);
++  if (PrimaryFS) TheDriver.PrimaryExecutionVFS = VFS;
+   auto TargetAndMode = ToolChain::getTargetAndModeFromProgramName(ProgName);
+--- a/include/clang/Driver/Driver.h
++++ b/include/clang/Driver/Driver.h
+@@ -826,2 +826,3 @@
+   std::optional<unsigned> PrimaryQueryFD;
++  IntrusiveRefCntPtr<llvm::vfs::FileSystem> PrimaryExecutionVFS;
+   SmallVector<const char *, 16> NativeTargetDefaults;
+--- a/lib/Driver/Driver.cpp
++++ b/lib/Driver/Driver.cpp
+@@ -1841,1 +1841,6 @@
++  // Preparation also runs in a primary query. Final actions and jobs do not:
++  // retain their native file reads after configuration/toolchain discovery.
++  if (!PrimaryQueryFD && PrimaryExecutionVFS)
++    VFS = PrimaryExecutionVFS;
++
+   if (!HandleImmediateArgs(*C)) {
diff --git a/pkgs/development/compilers/llvm/common/clang/native-target-mode.patch b/pkgs/development/compilers/llvm/common/clang/native-target-mode.patch
new file mode 100644
index 000000000000..15d920e2d174
--- /dev/null
+++ b/pkgs/development/compilers/llvm/common/clang/native-target-mode.patch
@@ -0,0 +1,83 @@
+diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp
+--- a/lib/Driver/Driver.cpp
++++ b/lib/Driver/Driver.cpp
+@@ -1518,36 +1518,3 @@
+-  // Configured defaults yield only to an explicitly requested target. Mode
+-  // options such as -m32 select a variant of the configured target and keep
+-  // them, as the wrapper's own -target prefix did.
+-  if (!NativeDefaultTarget.empty()) {
+-    llvm::Triple Expected(llvm::Triple::normalize(NativeDefaultTarget));
+-    llvm::Triple Requested = Expected;
+-    if (const Arg *A = Args.getLastArg(options::OPT_target))
+-      Requested = llvm::Triple(llvm::Triple::normalize(A->getValue()));
+-    if (Expected.isMacOSX()) Expected.setOS(llvm::Triple::MacOSX);
+-    if (Requested.isMacOSX()) Requested.setOS(llvm::Triple::MacOSX);
+-    if (Expected == Requested) {
+-      bool DefaultsError = false;
+-      SmallVector<const char *, 32> HostDefaults;
+-      for (const char *Flag : NativeTargetDefaults) {
+-        HostDefaults.push_back("-Xarch_host");
+-        HostDefaults.push_back(Flag);
+-      }
+-      InputArgList Defaults = ParseArgStrings(HostDefaults,
+-          /*UseDriverMode=*/false, DefaultsError);
+-      ContainsError |= DefaultsError;
+-      for (auto *A : Args) appendOneArg(Defaults, A);
+-      Args = std::move(Defaults);
+-    } else if (!PrimaryQueryFD) {
+-      int Suppress = 0;
+-      if (const char *Value = ::getenv("NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING"))
+-        if (StringRef(Value).getAsInteger(10, Suppress)) Suppress = 0;
+-      if (Suppress < 1)
+-        llvm::errs() << "warning: configured target defaults omitted for "
+-                     << Requested.str() << " (configured "
+-                     << NativeDefaultTarget << ")\n";
+-    }
+-  }
+-
+   // In CL mode, look for any pass-through arguments
+   if (IsCLMode() && !ContainsError) {
+     SmallVector<const char *, 16> CLModePassThroughArgList;
+@@ -1572,3 +1539,36 @@
++  // Configured defaults yield only to an explicitly requested target. Mode
++  // options such as -m32 select a variant of the configured target and keep
++  // them, as the wrapper's own -target prefix did.
++  if (!NativeDefaultTarget.empty()) {
++    llvm::Triple Expected(llvm::Triple::normalize(NativeDefaultTarget));
++    llvm::Triple Requested = Expected;
++    if (const Arg *A = Args.getLastArg(options::OPT_target))
++      Requested = llvm::Triple(llvm::Triple::normalize(A->getValue()));
++    if (Expected.isMacOSX()) Expected.setOS(llvm::Triple::MacOSX);
++    if (Requested.isMacOSX()) Requested.setOS(llvm::Triple::MacOSX);
++    if (Expected == Requested) {
++      bool DefaultsError = false;
++      SmallVector<const char *, 32> HostDefaults;
++      for (const char *Flag : NativeTargetDefaults) {
++        HostDefaults.push_back("-Xarch_host");
++        HostDefaults.push_back(Flag);
++      }
++      InputArgList Defaults = ParseArgStrings(HostDefaults,
++          /*UseDriverMode=*/false, DefaultsError);
++      ContainsError |= DefaultsError;
++      for (auto *A : Args) appendOneArg(Defaults, A);
++      Args = std::move(Defaults);
++    } else if (!PrimaryQueryFD) {
++      int Suppress = 0;
++      if (const char *Value = ::getenv("NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING"))
++        if (StringRef(Value).getAsInteger(10, Suppress)) Suppress = 0;
++      if (Suppress < 1)
++        llvm::errs() << "warning: configured target defaults omitted for "
++                     << Requested.str() << " (configured "
++                     << NativeDefaultTarget << ")\n";
++    }
++  }
++
+   // Check for working directory option before accessing any files
+   if (Arg *WD = Args.getLastArg(options::OPT_working_directory))
+     if (VFS->setCurrentWorkingDirectory(WD->getValue()))
+@@ -1621,2 +1621,3 @@
+-  if (IsCLMode()) {
+-    // clang-cl targets MSVC-style Win32.
++  if (IsCLMode() && NativeDefaultTarget.empty()) {
++    // clang-cl targets MSVC-style Win32 unless the wrapper supplies a default.
++    // Preserve the configured target as an explicit wrapper -target prefix did.
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
index 9e7f80e4b4c2..27e2ba28a86e 100644
--- a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
@@ -121,6 +121,14 @@ let
           libclang =
             let
               clangWithLauncher = prev.libclang.overrideAttrs (old: {
+                patches =
+                  (old.patches or [ ])
+                  ++ lib.optional ((old.passthru.nativePrimaryQuery or null) != null) (
+                    if lib.versionOlder llvmVersion "21" then
+                      ./patches/clang/native-primary-query-cache.patch
+                    else
+                      ./patches/clang/native-primary-query-cache-21.patch
+                  );
                 separateDebugInfo = false; # Otherwise, the debug output is huge (too large for Hydra).
                 postInstall = (old.postInstall or "") + ''
                   moveToOutput bin/clang-deps-launcher.py "$python"
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache-21.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache-21.patch
new file mode 100644
index 000000000000..ea02418e4034
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache-21.patch
@@ -0,0 +1,19 @@
+From: Nixpkgs contributors <nixpkgs@users.noreply.github.com>
+Subject: [PATCH] driver: reject primary-frame cache execution before dispatch
+
+Swift's LLVM 21 fork dispatches clang-cache before selecting DriverMode.
+Retain the primary-frame guard before cache execution at that boundary.
+
+---
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -448,6 +448,8 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+   const char *ProgName =
+       ToolContext.NeedsPrependArg ? ToolContext.PrependArg : ToolContext.Path;
++  if (PrimaryArgsFD && isClangCache(
++      ToolChain::getTargetAndModeFromProgramName(ProgName).ModeSuffix)) return 1;
+   if (isClangCache(ToolChain::getTargetAndModeFromProgramName(ProgName).ModeSuffix)) {
+     if (std::optional<int> ExitCode = handleClangCacheInvocation(Args, Saver))
+       return *ExitCode;
+     // handleClangCacheInvocation resets the ProgName.
diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache.patch b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache.patch
new file mode 100644
index 000000000000..b7d27fdffeef
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/patches/clang/native-primary-query-cache.patch
@@ -0,0 +1,26 @@
+From e24dcdea44d596108f75eeaee2aa3a251231a799 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Thu, 8 Oct 2026 16:40:56 -0700
+Subject: [PATCH] driver: reject unsupported query cache mode before cache
+ execution
+
+Assisted-by: Codex (gpt-6-astra)
+---
+ tools/driver/driver.cpp | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/tools/driver/driver.cpp b/tools/driver/driver.cpp
+index 14bc5f2..1064161 100644
+--- a/tools/driver/driver.cpp
++++ b/tools/driver/driver.cpp
+@@ -450,6 +450,7 @@ int clang_main(int Argc, char **Argv, const llvm::ToolContext &ToolContext) {
+   const char *ProgName =
+       ToolContext.NeedsPrependArg ? ToolContext.PrependArg : ToolContext.Path;
+   StringRef DriverMode = getDriverMode(ProgName, llvm::ArrayRef(Args).slice(1));
++  if (PrimaryArgsFD && isClangCache(DriverMode)) return 1;
+   if (isClangCache(DriverMode)) {
+     if (std::optional<int> ExitCode = handleClangCacheInvocation(Args, Saver))
+       return *ExitCode;
+-- 
+2.43.0
+
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
index 9c136c033303..7c1a014e0211 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/patches/6.4/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -1,7 +1,7 @@
 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Randy Eckenrode <randy@largeandhighquality.com>
 Date: Sun, 4 Jan 2026 14:37:05 -0500
-Subject: [PATCH 1/9] Read C and C++ stdlib flags from the wrapped compiler
+Subject: [PATCH] Read C and C++ stdlib defaults from the wrapped compiler
 MIME-Version: 1.0
 Content-Type: text/plain; charset=UTF-8
 Content-Transfer-Encoding: 8bit
@@ -14,25 +14,43 @@ While it is possible to create a sysroot for use with Swift, this has
 negative affects on every package that wants to use Swift and compile
 C++ code. The C++ library must be removed from the standard platform
 configuration, which makes adding Swift as a dependency too disruptive.
+
+Prefer the selected provider config before explicit arguments in both driver
+interpretation paths. Keep the original support-file fallback for older
+wrappers, and only add its C++ headers when interoperation is enabled. Cache
+file presence separately from its tokens so an empty config remains valid.
 ---
- include/swift/Nixpkgs/NixCC.h           | 76 +++++++++++++++++++++++++
- lib/CMakeLists.txt                      |  1 +
- lib/ClangImporter/CMakeLists.txt        |  3 +-
- lib/ClangImporter/ClangImporter.cpp     |  9 +++
- lib/ClangImporter/ClangIncludePaths.cpp | 10 ++++
- lib/Nixpkgs/CMakeLists.txt              |  4 ++
- lib/Nixpkgs/NixCC.cpp                   | 15 +++++
- 7 files changed, 117 insertions(+), 1 deletion(-)
- create mode 100644 include/swift/Nixpkgs/NixCC.h
- create mode 100644 lib/Nixpkgs/CMakeLists.txt
- create mode 100644 lib/Nixpkgs/NixCC.cpp
+ include/swift/ClangImporter/ClangImporter.h |  3 +-
+ include/swift/Nixpkgs/NixCC.h               | 82 +++++++++++++++++++++++++++++
+ lib/CMakeLists.txt                          |  1 +
+ lib/ClangImporter/CMakeLists.txt            |  3 +-
+ lib/ClangImporter/ClangImporter.cpp         | 11 ++++
+ lib/ClangImporter/ClangIncludePaths.cpp     | 20 +++++--
+ lib/Frontend/CompilerInvocation.cpp         |  2 +-
+ lib/Nixpkgs/CMakeLists.txt                  |  4 ++
+ lib/Nixpkgs/NixCC.cpp                       | 15 ++++++
+ 9 files changed, 134 insertions(+), 7 deletions(-)
 
+diff --git a/include/swift/ClangImporter/ClangImporter.h b/include/swift/ClangImporter/ClangImporter.h
+index feff598..ebeab94 100644
+--- a/include/swift/ClangImporter/ClangImporter.h
++++ b/include/swift/ClangImporter/ClangImporter.h
+@@ -259,7 +259,8 @@ public:
+   static llvm::opt::InputArgList
+   createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+                   const SearchPathOptions &SearchPathOpts,
+-                  clang::driver::Driver &clangDriver);
++                  clang::driver::Driver &clangDriver,
++                  bool enableCXXInterop);
+ 
+   ClangImporter(const ClangImporter &) = delete;
+   ClangImporter(ClangImporter &&) = delete;
 diff --git a/include/swift/Nixpkgs/NixCC.h b/include/swift/Nixpkgs/NixCC.h
 new file mode 100644
-index 00000000000..4669c2c4486
+index 0000000..08edbfe
 --- /dev/null
 +++ b/include/swift/Nixpkgs/NixCC.h
-@@ -0,0 +1,76 @@
+@@ -0,0 +1,82 @@
 +// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 +#pragma once
 +
@@ -48,16 +66,17 @@ index 00000000000..4669c2c4486
 +#include <optional>
 +#include <string>
 +
-+using nixsupportcache_t = std::unordered_map<std::string, std::vector<std::string>>;
++using nixsupportcache_t = std::unordered_map<std::string, std::optional<std::vector<std::string>>>;
 +extern void accessNixSupportCache(std::function<void(nixsupportcache_t&)>&& fn);
 +
 +template<typename T>
-+void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
-+  if (flagFile == nullptr) return;
++bool addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
++  if (flagFile == nullptr) return false;
 +  const std::string flagFileName{flagFile};
-+  
++
++  bool found = false;
 +  accessNixSupportCache([&](nixsupportcache_t& nixSupportCache) {
-+    const auto [argIterator, didInsert] = nixSupportCache.insert({flagFileName, std::vector<std::string>{}});
++    const auto [argIterator, didInsert] = nixSupportCache.try_emplace(flagFileName, std::nullopt);
 +    auto& argVector = argIterator->second;
 +
 +    if (didInsert) {
@@ -76,14 +95,14 @@ index 00000000000..4669c2c4486
 +      for (const auto& maybePathFn : paths) {
 +        auto maybePath = maybePathFn();
 +        if (!maybePath.has_value()) continue;
-+        
++
 +        const std::filesystem::path path = maybePath.value();
 +        const auto clang = path.parent_path() / "clang";
 +
 +        if (exists(clang)) {
 +          const auto realClang = canonical(clang);
 +          const auto flagFilePath = realClang.parent_path().parent_path() / "nix-support" / flagFileName;
-+          
++
 +          // Treat `flagFile` as a response file for Clang. Because Clang expects response
 +          // files to be expanded already at this point, it has to be expanded manually.
 +          if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(llvm::StringRef(flagFilePath))) {
@@ -92,8 +111,9 @@ index 00000000000..4669c2c4486
 +            llvm::SmallVector<const char*> args;
 +            llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
 +
++            argVector.emplace();
 +            for (const auto& arg : args) {
-+              argVector.emplace_back(arg);
++              argVector->emplace_back(arg);
 +            }
 +
 +            break; // We have an `argVector` with the args. Short-circuit the loop and don’t check further.
@@ -101,16 +121,20 @@ index 00000000000..4669c2c4486
 +        }
 +      }
 +    }
-+    
++
 +    // At this point, `argVector` is either the cached vector or the freshly populated one.
 +    // Either way, it has the requested flags.
-+    for (const auto& arg : argVector) {
-+      invocationArgStrs.emplace_back(arg.c_str());
++    found = argVector.has_value();
++    if (found) {
++      for (const auto& arg : *argVector) {
++        invocationArgStrs.emplace_back(arg.c_str());
++      }
 +    }
 +  });
++  return found;
 +}
 diff --git a/lib/CMakeLists.txt b/lib/CMakeLists.txt
-index fe5b2c4c867..c8037f3baae 100644
+index fe5b2c4..c8037f3 100644
 --- a/lib/CMakeLists.txt
 +++ b/lib/CMakeLists.txt
 @@ -58,6 +58,7 @@ add_subdirectory(Localization)
@@ -122,7 +146,7 @@ index fe5b2c4c867..c8037f3baae 100644
  add_subdirectory(Parse)
  add_subdirectory(PrintAsClang)
 diff --git a/lib/ClangImporter/CMakeLists.txt b/lib/ClangImporter/CMakeLists.txt
-index 2eb5b1fa131..adfdb95a912 100644
+index 2eb5b1f..adfdb95 100644
 --- a/lib/ClangImporter/CMakeLists.txt
 +++ b/lib/ClangImporter/CMakeLists.txt
 @@ -36,7 +36,8 @@ add_swift_host_library(swiftClangImporter STATIC
@@ -136,7 +160,7 @@ index 2eb5b1fa131..adfdb95a912 100644
  target_link_libraries(swiftClangImporter INTERFACE
    clangDependencyScanning)
 diff --git a/lib/ClangImporter/ClangImporter.cpp b/lib/ClangImporter/ClangImporter.cpp
-index 2815b8baf4c..9f3f44a3f25 100644
+index 2815b8b..12f1a86 100644
 --- a/lib/ClangImporter/ClangImporter.cpp
 +++ b/lib/ClangImporter/ClangImporter.cpp
 @@ -50,6 +50,7 @@
@@ -147,23 +171,26 @@ index 2815b8baf4c..9f3f44a3f25 100644
  #include "swift/Parse/ParseVersion.h"
  #include "swift/Strings.h"
  #include "swift/Subsystems.h"
-@@ -624,6 +625,14 @@ void importer::getNormalInvocationArguments(
+@@ -624,7 +625,17 @@ void importer::getNormalInvocationArguments(
      });
    }
  
 +  // Ensure libc is available. The C standard library is separate from the sysroot
 +  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
-+  addFlagsFromNixCC(invocationArgStrs, "libc-cflags");
-+  
-+  // Ensure the libc++ headers are available. The C++ standard library is separate
-+  // from the sysroot on most platforms in Nixpkgs.
-+  addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
++  bool hasDriverDefaults = addFlagsFromNixCC(invocationArgStrs, "cc-importer.cfg");
++  if (!hasDriverDefaults)
++    addFlagsFromNixCC(invocationArgStrs, "libc-cflags");
 +
    if (LangOpts.EnableCXXInterop) {
++    // Older wrappers expose the C++ provider through a separate support file.
++    if (!hasDriverDefaults)
++      addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
++
      if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
        invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
+     }
 diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
-index 5bc725811f7..cd1f5814b89 100644
+index 5bc7258..94804ce 100644
 --- a/lib/ClangImporter/ClangIncludePaths.cpp
 +++ b/lib/ClangImporter/ClangIncludePaths.cpp
 @@ -18,6 +18,7 @@
@@ -174,25 +201,75 @@ index 5bc725811f7..cd1f5814b89 100644
  #include "clang/Driver/Driver.h"
  #include "clang/Driver/ToolChain.h"
  #include "clang/Frontend/CompilerInstance.h"
-@@ -191,6 +192,15 @@ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+@@ -184,13 +185,24 @@ static std::optional<Path> findFirstIncludeDir(
+ llvm::opt::InputArgList
+ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+                                const SearchPathOptions &SearchPathOpts,
+-                               clang::driver::Driver &clangDriver) {
++                               clang::driver::Driver &clangDriver,
++                               bool enableCXXInterop) {
+   // Flags passed to Swift with `-Xcc` might affect include paths.
+   std::vector<const char *> clangArgs;
+   clangArgs.reserve(ClangImporterOpts.ExtraArgs.size());
++  bool hasDriverDefaults = addFlagsFromNixCC(clangArgs, "cc-importer.cfg");
    for (const auto &each : ClangImporterOpts.ExtraArgs) {
      clangArgs.push_back(each.c_str());
    }
 +
 +  // Ensure libc is available. The C standard library is separate from the sysroot
 +  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
-+  addFlagsFromNixCC(clangArgs, "libc-cflags");
-+  
-+  // Ensure the libc++ headers are available. The C++ standard library is separate
-+  // from the sysroot on most platforms in Nixpkgs.
-+  addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
++  if (!hasDriverDefaults)
++    addFlagsFromNixCC(clangArgs, "libc-cflags");
++
++  if (enableCXXInterop && !hasDriverDefaults)
++    addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
 +
    llvm::opt::InputArgList clangDriverArgs =
        parseClangDriverArgs(clangDriver, clangArgs);
    // If a sysroot was explicitly passed to Swift, make sure to pass it to the
+@@ -223,7 +235,7 @@ getLibcFileMapping(const ASTContext &ctx, StringRef modulemapFileName,
+       ClangImporter::createClangDriver(ctx.LangOpts, ctx.ClangImporterOpts,
+                                        vfs);
+   auto clangDriverArgs = ClangImporter::createClangArgs(
+-      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
++      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
+ 
+   llvm::opt::ArgStringList includeArgStrings;
+   const auto &clangToolchain =
+@@ -303,7 +315,7 @@ static void getLibStdCxxFileMapping(
+       ClangImporter::createClangDriver(ctx.LangOpts, ctx.ClangImporterOpts,
+                                        vfs);
+   auto clangDriverArgs = ClangImporter::createClangArgs(
+-      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
++      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
+ 
+   llvm::opt::ArgStringList stdlibArgStrings;
+   const auto &clangToolchain =
+@@ -505,7 +517,7 @@ void GetWindowsFileMappings(
+       ClangImporter::createClangDriver(Context.LangOpts,
+                                        Context.ClangImporterOpts, driverVFS);
+   const llvm::opt::InputArgList Args = ClangImporter::createClangArgs(
+-      Context.ClangImporterOpts, Context.SearchPathOpts, Driver);
++      Context.ClangImporterOpts, Context.SearchPathOpts, Driver, Context.LangOpts.EnableCXXInterop);
+   const clang::driver::ToolChain &ToolChain = Driver.getToolChain(Args, Triple);
+   llvm::vfs::FileSystem &VFS = ToolChain.getVFS();
+ 
+diff --git a/lib/Frontend/CompilerInvocation.cpp b/lib/Frontend/CompilerInvocation.cpp
+index 933165c..d058c3b 100644
+--- a/lib/Frontend/CompilerInvocation.cpp
++++ b/lib/Frontend/CompilerInvocation.cpp
+@@ -411,7 +411,7 @@ void CompilerInvocation::computeCXXStdlibOptions() {
+     auto [clangDriver, clangDiagEngine, clangDiagOpts] =
+         ClangImporter::createClangDriver(LangOpts, ClangImporterOpts);
+     auto clangDriverArgs = ClangImporter::createClangArgs(
+-        ClangImporterOpts, SearchPathOpts, clangDriver);
++        ClangImporterOpts, SearchPathOpts, clangDriver, LangOpts.EnableCXXInterop);
+     auto &clangToolchain =
+         clangDriver.getToolChain(clangDriverArgs, LangOpts.Target);
+     auto cxxStdlibKind = clangToolchain.GetCXXStdlibType(clangDriverArgs);
 diff --git a/lib/Nixpkgs/CMakeLists.txt b/lib/Nixpkgs/CMakeLists.txt
 new file mode 100644
-index 00000000000..691ce9f4427
+index 0000000..691ce9f
 --- /dev/null
 +++ b/lib/Nixpkgs/CMakeLists.txt
 @@ -0,0 +1,4 @@
@@ -202,7 +279,7 @@ index 00000000000..691ce9f4427
 +  NixCC.cpp)
 diff --git a/lib/Nixpkgs/NixCC.cpp b/lib/Nixpkgs/NixCC.cpp
 new file mode 100644
-index 00000000000..7df2071dd28
+index 0000000..7df2071
 --- /dev/null
 +++ b/lib/Nixpkgs/NixCC.cpp
 @@ -0,0 +1,15 @@
@@ -221,6 +298,3 @@ index 00000000000..7df2071dd28
 +  std::lock_guard<std::mutex> lock{nixSupportCacheMutex};
 +  fn(NixSupportCache);
 +}
--- 
-2.54.0
-
diff --git a/pkgs/development/tools/misc/binutils/2.38/default.nix b/pkgs/development/tools/misc/binutils/2.38/default.nix
index 52719f68aa85..89953203c225 100644
--- a/pkgs/development/tools/misc/binutils/2.38/default.nix
+++ b/pkgs/development/tools/misc/binutils/2.38/default.nix
@@ -95,6 +95,10 @@ stdenv.mkDerivation {
       excludes = [ "opcodes/s390-opc.c" ];
     })
   ]
+  # The older VC4 fork also lacks the empty-argument behavior checked by this regression.
+  ++ lib.optional (
+    !targetPlatform.isVc4
+  ) ../../../../compilers/gcc/common/libiberty-writeargv-newlines.patch
   ++ lib.optional targetPlatform.isiOS ./support-ios.patch
   ++ lib.optional stdenv.targetPlatform.isWindows ./windres-locate-gcc.patch
   ++
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 30afe28c4a53..db4be14c8541 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -89,6 +89,9 @@ stdenv.mkDerivation (finalAttrs: {
   # fetchpatch! All mutable patches (generated by GitHub or cgit) that are
   # needed here should be included directly in Nixpkgs as files.
   patches = [
+    # Keep libiberty's response writer inverse to its native argument parser.
+    ../../../compilers/gcc/common/libiberty-writeargv-newlines.patch
+
     # Make binutils output deterministic by default.
     ./deterministic.patch
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
index b87911c27e31..c2b25c91b88c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/default.nix
@@ -28,6 +28,7 @@ let
   };
 
   patches = [
+    ../../../../development/compilers/gcc/common/libiberty-writeargv-newlines.patch
     # Make binutils output deterministic by default.
     ./deterministic.patch
     # Fix __attribute__, to fix mmap-related assertion failures.
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index f1390cd0a5e3..d0f3c50250ca 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -35,6 +35,7 @@ let
   };
 
   patches = [
+    ../../../../development/compilers/gcc/common/libiberty-writeargv-newlines.patch
     # Make binutils output deterministic by default.
     ./deterministic.patch
   ];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
index b9248f6e08aa..03abaa029ff8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -9,6 +9,7 @@
   musl,
   binutils,
   gnumake,
+  gnupatch,
   gnused,
   gnugrep,
   gawk,
@@ -57,6 +58,7 @@ bash.runCommand "${pname}-${version}"
       gcc
       binutils
       gnumake
+      gnupatch
       gnused
       gnugrep
       gawk
@@ -113,6 +115,7 @@ bash.runCommand "${pname}-${version}"
     ln -s ../mpc-${mpcVersion} mpc
 
     # Patch
+    patch -Np1 -i ${../../../../development/compilers/gcc/common/libiberty-writeargv-newlines.patch}
     # doesn't recognise musl
     sed -i 's|"os/gnu-linux"|"os/generic"|' libstdc++-v3/configure.host
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
index d4ac9e2d1310..03571bb62f2f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/common.nix
@@ -19,6 +19,8 @@ let
       hash = "sha256-unPDAwW0F6ZSjSNLRiO3zcTHPKZKflK+2Yu8SYX1e8Q=";
     })
     ./configure-skip-target-libs-hooks.patch
+    # Preserve literal newlines when GCC and collect2 exchange response files.
+    ../../../../development/compilers/gcc/common/libiberty-writeargv-newlines.patch
   ];
 in
 {
