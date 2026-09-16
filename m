From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: 9.11 -> 9.12
Date: Wed, 16 Sep 2026 21:37:15 +0000
Message-ID: <564032.patch.b5d1845f578c@nixpkgs.nixlore.dev>
In-Reply-To: <564032@nixpkgs.nixlore.dev>
References: <564032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564032/commits/b5d1845f578c3ee31ac468e498641589c4400d34
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://lists.gnu.org/archive/html/coreutils-announce/2026-09/msg00000.html
---
 .../by-name/co/coreutils/CVE-2026-56391.patch |  45 -----
 .../by-name/co/coreutils/CVE-2026-56392.patch |  57 ------
 ..._and_printenv_when_outputting_to_tty.patch | 171 ++++++++++++++++++
 pkgs/by-name/co/coreutils/package.nix         |   8 +-
 4 files changed, 175 insertions(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/co/coreutils/CVE-2026-56391.patch
 delete mode 100644 pkgs/by-name/co/coreutils/CVE-2026-56392.patch
 create mode 100644 pkgs/by-name/co/coreutils/only_quote_env_and_printenv_when_outputting_to_tty.patch

diff --git a/pkgs/by-name/co/coreutils/CVE-2026-56391.patch b/pkgs/by-name/co/coreutils/CVE-2026-56391.patch
deleted file mode 100644
index 04f8d0506a13..000000000000
--- a/pkgs/by-name/co/coreutils/CVE-2026-56391.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From d64e35a8a4c0e4608321433e0d84d917e4e36371 Mon Sep 17 00:00:00 2001
-From: Paul Eggert <eggert@cs.ucla.edu>
-Date: Tue, 28 Apr 2026 11:25:00 -0700
-Subject: [PATCH] uniq: fix read overrun with -w
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Problem reported by Michał Majchrowicz.
-* src/uniq.c (find_field): Fix typo.
-* tests/uniq/uniq.pl (add_z_variants): Test for the bug.
----
- src/uniq.c         | 4 ++--
- tests/uniq/uniq.pl | 3 +++
- 2 files changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/src/uniq.c b/src/uniq.c
-index 30463598a5..5834596f98 100644
---- a/src/uniq.c
-+++ b/src/uniq.c
-@@ -285,8 +285,8 @@ find_field (struct linebuffer const *line, idx_t *plen)
-   else
-     {
-       char *ep = lp;
--      for (idx_t i = check_chars; 0 < i && lp < lim; i--)
--        ep += mcel_scan (lp, lim).len;
-+      for (idx_t i = check_chars; 0 < i && ep < lim; i--)
-+        ep += mcel_scan (ep, lim).len;
-       len = ep - lp;
-     }
- 
-diff --git a/tests/uniq/uniq.pl b/tests/uniq/uniq.pl
-index b558fb3ee2..0df7ec62d7 100755
---- a/tests/uniq/uniq.pl
-+++ b/tests/uniq/uniq.pl
-@@ -234,6 +234,9 @@ ($)
-         "  - 'separate'\n" .
-         "  - 'both'\n" .
-         "Try '$prog --help' for more information.\n"}],
-+ # Test for read buffer overrun.
-+ do { my $longline = "\360\237\230\200" . "A" x 255 . "\n";
-+      ['146', '-w256', {IN  => $longline x 2}, {OUT => $longline}] },
- );
- 
- # Locale related tests
diff --git a/pkgs/by-name/co/coreutils/CVE-2026-56392.patch b/pkgs/by-name/co/coreutils/CVE-2026-56392.patch
deleted file mode 100644
index 8838ea5134c1..000000000000
--- a/pkgs/by-name/co/coreutils/CVE-2026-56392.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-From b60a159fdc5bfcf9988d3a4cb6f53abe8ad5d35d Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
-Date: Tue, 28 Apr 2026 20:33:10 +0100
-Subject: [PATCH] unexpand: fix heap overflow
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-* src/unexpand.c (unexpand): Use xinmalloc() to gracefully
-handle overflow.  Also use the runtime locale specific MB_CUR_MAX
-rather than the worst case MB_LEN_MAX.
-* tests/unexpand/mb.sh: Add a test case that fails in a default
-glibc build with either MB_CUR_MAX or MB_LEN_MAX.
-* NEWS: Mention the bug fix.
-Reported by Michał Majchrowicz.
----
- src/unexpand.c       | 2 +-
- tests/unexpand/mb.sh | 8 ++++++++
- 3 files changed, 9 insertions(+), 1 deletion(-)
-
-diff --git a/src/unexpand.c b/src/unexpand.c
-index 3cbff1b129..c859c17a3e 100644
---- a/src/unexpand.c
-+++ b/src/unexpand.c
-@@ -131,7 +131,7 @@ unexpand (void)
-   /* The worst case is a non-blank character, then one blank, then a
-      tab stop, then MAX_COLUMN_WIDTH - 1 blanks, then a non-blank; so
-      allocate MAX_COLUMN_WIDTH bytes to store the blanks.  */
--  pending_blank = ximalloc (max_column_width * sizeof (char) * MB_LEN_MAX);
-+  pending_blank = xinmalloc (max_column_width, MB_CUR_MAX);
- 
-   while (true)
-     {
-diff --git a/tests/unexpand/mb.sh b/tests/unexpand/mb.sh
-index 76a2679035..076a1c1ae5 100755
---- a/tests/unexpand/mb.sh
-+++ b/tests/unexpand/mb.sh
-@@ -17,6 +17,7 @@
- 
- . "${srcdir=.}/tests/init.sh"; path_prepend_ ./src
- print_ver_ unexpand printf
-+getlimits_
- 
- test "$LOCALE_FR_UTF8" != none || skip_ "French UTF-8 locale not available"
- export LC_ALL="$LOCALE_FR_UTF8"
-@@ -161,4 +162,11 @@ EOF
- unexpand -a ./in ./in > out || fail=1
- compare exp out > /dev/null 2>&1 || fail=1
- 
-+# Ensure overflow is handed gracefully
-+# coreutils v9.11 induced a buffer overflow with mb_mul=4 (or 16).
-+for mb_mul in 4 6; do
-+  printf '   \n' | unexpand -t $(expr $SIZE_MAX / $mb_mul + 1) 2>err; ret=$?
-+  test "$ret" = 1 || test "$ret" = 0 || { cat err; fail=1; }
-+done
-+
- Exit $fail
diff --git a/pkgs/by-name/co/coreutils/only_quote_env_and_printenv_when_outputting_to_tty.patch b/pkgs/by-name/co/coreutils/only_quote_env_and_printenv_when_outputting_to_tty.patch
new file mode 100644
index 000000000000..9f55ae30422b
--- /dev/null
+++ b/pkgs/by-name/co/coreutils/only_quote_env_and_printenv_when_outputting_to_tty.patch
@@ -0,0 +1,171 @@
+From 782a1e5bc2090212273bb731dceee2cc2a071e54 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?P=C3=A1draig=20Brady?= <P@draigBrady.com>
+Date: Tue, 15 Sep 2026 20:26:28 +0100
+Subject: [PATCH] env,printenv: only quote when outputting to terminals
+
+To support albeit non-robust but existing use cases like:
+
+  env | grep SPARK_JAVA_OPT_ | sort -t_ -k4 -n |
+   sed 's/[^=]*=\(.*\)/\1/g' > java_opts.txt
+  readarray -t SPARK_EXECUTOR_JAVA_OPTS < java_opts.txt
+  ...
+  CMD=("${JAVA_HOME}/bin/java" "${SPARK_EXECUTOR_JAVA_OPTS[@]}" ...)
+
+* src/env.c (main): Restrict quoting to terminals.
+* src/printenv.c (main): Likewise.
+* tests/env/env.sh: Adjust accordingly.
+* tests/misc/printenv.sh: Likewise.
+* doc/coreutils.texi: Likewise. (Omitted by mdaniels5757 to avoid needing makeinfo.)
+
+Link: https://github.com/coreutils/coreutils/issues/355
+---
+ doc/coreutils.texi     | 16 ++++++----------
+ src/env.c              |  2 +-
+ src/printenv.c         |  2 +-
+ tests/env/env.sh       | 31 +++++++------------------------
+ tests/misc/printenv.sh | 40 ++++------------------------------------
+ 5 files changed, 19 insertions(+), 72 deletions(-)
+
+diff --git a/src/env.c b/src/env.c
+index e646cba96d786a19153aa02c6abbc2c2c7c09fbf..8fff89e72f9ed7d1ab34d0f6dde41a7fd85c1de7 100644
+--- a/src/env.c
++++ b/src/env.c
+@@ -1113,7 +1113,7 @@ main (int argc, char **argv)
+ 
+   /* Get the value from QUOTING_STYLE before unsetting environment
+      variables.  */
+-  if (!opt_nul_terminate_output)
++  if (!opt_nul_terminate_output && isatty (STDOUT_FILENO))
+     {
+       int qs = getenv_quoting_style ();
+       if (qs < 0)
+diff --git a/src/printenv.c b/src/printenv.c
+index dba87f373fb576b04259f0be890540b2ea962247..00ca29f55baf7a7a88eb1e42ec7e1f99c09f0560 100644
+--- a/src/printenv.c
++++ b/src/printenv.c
+@@ -113,7 +113,7 @@ main (int argc, char **argv)
+   bool quote_output = false;
+   idx_t const n_args = argc - optind;
+ 
+-  if (!opt_nul_terminate_output && (n_args <= 0 || isatty (STDOUT_FILENO)))
++  if (!opt_nul_terminate_output && isatty (STDOUT_FILENO))
+     {
+       int qs = getenv_quoting_style ();
+       if (qs < 0)
+diff --git a/tests/env/env.sh b/tests/env/env.sh
+index be822e3460233de584f910fe51cee0a2c3290264..8853e016332615ce413fefc94f66e168396fbc4f 100755
+--- a/tests/env/env.sh
++++ b/tests/env/env.sh
+@@ -91,18 +91,14 @@ EOF
+ compare exp out || fail=1
+ 
+ # env shouldn't care what encoding name or value is
+-cat <<\EOF >exp || framework_failure_
+-NON_UTF8_TEST=''$'\240'
+-EOF
++printf 'NON_UTF8_TEST=\240\n' > exp || framework_failure_
+ env $(printf 'NON_UTF8_TEST=\240') env > all || fail=1
+ grep '^NON_UTF8_TEST' all | LC_ALL=C sort > out || framework_failure_
+ compare exp out || fail=1
+ 
+-cat <<\EOF >exp || framework_failure_
+-'NON_UTF8_TEST'$'\240'=1
+-EOF
++printf 'NON_UTF8_TEST\240=1\n' > exp || framework_failure_
+ env $(printf 'NON_UTF8_TEST\240=1') env > all || fail=1
+-grep "^'NON_UTF8_TEST" all | LC_ALL=C sort > out || framework_failure_
++grep "^NON_UTF8_TEST" all | LC_ALL=C sort > out || framework_failure_
+ compare exp out || fail=1
+ 
+ # PATH modifications affect exec.
+@@ -193,29 +189,16 @@ EOF
+ compare err_exp err || fail=1
+ done
+ 
+-# QUOTING_STYLE affects redirected output.
+-cat <<\EOF >exp-noargs-literal || framework_failure_
+-a b=c d
+-EOF
+-cat <<\EOF >exp-noargs-shell || framework_failure_
+-'a b'='c d'
+-EOF
+-tr "'" '"' <exp-noargs-shell >exp-noargs-c || framework_failure_
+-for qs in literal shell c; do
++# QUOTING_STYLE does not affect redirected output.
++printf '%s\n' 'a b=c d' > exp || framework_failure_
++for qs in literal shell-always invalid; do
+   env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
+     env >out-t 2>err || fail=1
+   grep -vE '^["'"'"']?'\
+ '(__CF_USER_TEXT_ENCODING|QUOTING_STYLE|(LD_ORIGIN_)?PATH)["'"'"']?=' \
+     out-t >out || framework_failure_
+-  compare exp-noargs-$qs out || fail=1
++  compare exp out || fail=1
+   compare /dev/null err || fail=1
+ done
+ 
+-# Check the behavior with an invalid value for QUOTING_STYLE.
+-printf 'env: ignoring invalid value of environment variable %s\n' \
+-  "QUOTING_STYLE: 'invalid'" >exp || framework_failure_
+-env QUOTING_STYLE=invalid env >out 2>err || fail=1
+-grep '^QUOTING_STYLE=invalid$' out || fail=1
+-compare exp err || fail=1
+-
+ Exit $fail
+diff --git a/tests/misc/printenv.sh b/tests/misc/printenv.sh
+index b8c3696c40f64ebb244dc9ca9a874a0dbb0fc4c2..33ad6cc51fae7574d74a5f19554a1b21e79f4285 100755
+--- a/tests/misc/printenv.sh
++++ b/tests/misc/printenv.sh
+@@ -80,48 +80,16 @@ compare exp out || fail=1
+ returns_ 1 env a=b=c printenv a=b > out || fail=1
+ compare /dev/null out || fail=1
+ 
+-# QUOTING_STYLE affects redirected output.
+-cat <<\EOF >exp-noargs-literal || framework_failure_
+-a b=c d
+-EOF
+-cat <<\EOF >exp-arg-literal || framework_failure_
+-c d
+-EOF
+-cat <<\EOF >exp-args-literal || framework_failure_
+-c d
+-c d
+-EOF
+-cat <<\EOF >exp-noargs-shell || framework_failure_
+-'a b'='c d'
+-EOF
+-cp exp-arg-literal exp-arg-shell &&
+-cp exp-args-literal exp-args-shell || framework_failure_
+-for t in noargs arg args; do
+-  tr "'" '"' <exp-$t-shell >exp-$t-c || framework_failure_
+-done
+-for qs in literal shell c; do
++# QUOTING_STYLE does not affect redirected output.
++printf '%s\n' 'a b=c d' > exp || framework_failure_
++for qs in literal shell-always invalid; do
+   env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
+     printenv >out-t 2>err || fail=1
+   grep -vE '^["'"'"']?'\
+ '(__CF_USER_TEXT_ENCODING|QUOTING_STYLE|(LD_ORIGIN_)?PATH)["'"'"']?=' \
+     out-t >out || framework_failure_
+-  compare exp-noargs-$qs out || fail=1
+-  compare /dev/null err || fail=1
+-  env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
+-    printenv 'a b' >out 2>err || fail=1
+-  compare exp-arg-$qs out || fail=1
+-  compare /dev/null err || fail=1
+-  env -i PATH="$PATH" QUOTING_STYLE=$qs 'a b'='c d' \
+-    printenv 'a b' 'a b' >out 2>err || fail=1
+-  compare exp-args-$qs out || fail=1
++  compare exp out || fail=1
+   compare /dev/null err || fail=1
+ done
+ 
+-# Check the behavior with an invalid value for QUOTING_STYLE.
+-printf 'printenv: ignoring invalid value of environment variable %s\n' \
+-  "QUOTING_STYLE: 'invalid'" >exp || framework_failure_
+-env QUOTING_STYLE=invalid printenv >out 2>err || fail=1
+-grep '^QUOTING_STYLE=invalid$' out || fail=1
+-compare exp err || fail=1
+-
+ Exit $fail
diff --git a/pkgs/by-name/co/coreutils/package.nix b/pkgs/by-name/co/coreutils/package.nix
index ff1ff75822ee..d649877a197e 100644
--- a/pkgs/by-name/co/coreutils/package.nix
+++ b/pkgs/by-name/co/coreutils/package.nix
@@ -51,16 +51,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "coreutils" + (optionalString (!minimal) "-full");
-  version = "9.11";
+  version = "9.12";
 
   src = fetchurl {
     url = "mirror://gnu/coreutils/coreutils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OUAk7aCllVIXztqc0SAeZdyPo6opwpURNaSVIdV8PMM=";
+    hash = "sha256-pIAZhVlzPps9qZnpBUOsb4iKLKpUTY1mTFofF+Uo4hA=";
   };
 
   patches = [
-    ./CVE-2026-56391.patch
-    ./CVE-2026-56392.patch
+    # https://github.com/NixOS/nixpkgs/pull/564032#issuecomment-5711340439
+    ./only_quote_env_and_printenv_when_outputting_to_tty.patch
   ];
 
   postPatch = ''
