From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeBinaryWrapper: add options to accept empty segments in suffix and prefix
Date: Sun, 11 Oct 2026 13:35:16 +0000
Message-ID: <572812.patch.b4855c57ae2b@nixpkgs.nixlore.dev>
In-Reply-To: <572812@nixpkgs.nixlore.dev>
References: <572812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572812/commits/b4855c57ae2be23e1e1a4b2c1423de0e681619e2
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to d2cbb4ba810112c938f92645fa58d3fcd1d5ce18.
A few exceptions have since been added to the wrapper.
To avoid that and give a way out to the callers, 2 new flags are added
to bypass the default protection.

The allowlist of variables that was created is replaced by these flags.

Also added tests to cover these cases.
---
 doc/stdenv/stdenv.chapter.md                  |  3 +
 .../build-support/setup-hooks/make-wrapper.sh |  4 +-
 pkgs/by-name/lu/luakit/package.nix            |  4 +-
 .../makeBinaryWrapper/make-binary-wrapper.sh  | 29 +++---
 pkgs/by-name/mu/mudlet/package.nix            |  1 -
 pkgs/development/interpreters/lua-5/wrap.sh   |  4 +-
 .../interpreters/lua-5/wrapper.nix            |  4 +-
 pkgs/development/lisp-modules/nix-cl.nix      |  4 +-
 pkgs/test/make-binary-wrapper/default.nix     |  2 +
 .../empty-segment/empty-segment.c             | 95 +++++++++++++++++++
 .../empty-segment/empty-segment.cmdline       |  2 +
 .../prefix-unchecked/prefix-unchecked.c       | 93 ++++++++++++++++++
 .../prefix-unchecked/prefix-unchecked.cmdline |  2 +
 .../prefix-unchecked/prefix-unchecked.env     |  4 +
 pkgs/test/make-wrapper/default.nix            | 14 +++
 15 files changed, 238 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c
 create mode 100644 pkgs/test/make-binary-wrapper/empty-segment/empty-segment.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.c
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.env

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index f7756c8167b9..c4d51c083876 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1198,6 +1198,9 @@ They cannot be overridden without rebuilding the package.
 
 If dependencies should be resolved at runtime, use `--suffix` to append fallback values to `PATH`.
 
+`makeBinaryWrapper` refuses a `--prefix` or `--suffix` value that would introduce an empty segment (an empty value, or a leading, trailing or doubled separator), because many `PATH`-like variables interpret an empty segment as the current directory.
+For variables where an empty segment is useful and safe, such as `LUA_PATH` where `;;` stands for the default search path, use `--prefix-unchecked` or `--suffix-unchecked` instead.
+
 There’s many more kinds of arguments, they are documented in `nixpkgs/pkgs/build-support/setup-hooks/make-wrapper.sh` for the `makeWrapper` implementation and in `nixpkgs/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh` for the `makeBinaryWrapper` implementation.
 
 `wrapProgram` is a convenience function you probably want to use most of the time, implemented by both `makeWrapper` and `makeBinaryWrapper`.
diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index 023ae4ce1a8c..444b957bbec1 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -33,6 +33,8 @@ assertExecutable() {
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
 # --suffix
+# --prefix-unchecked ENV SEP VAL  : same as --prefix/--suffix, accepted for compatibility
+# --suffix-unchecked                with makeBinaryWrapper
 # --prefix-each     ENV SEP VALS  : like --prefix, but VALS is a list
 # --suffix-each     ENV SEP VALS  : like --suffix, but VALS is a list
 # --prefix-contents ENV SEP FILES : like --suffix-each, but contents of FILES
@@ -145,7 +147,7 @@ makeShellWrapper() {
             command="${params[$((n + 1))]}"
             n=$((n + 1))
             echo "$command" >> "$wrapper"
-        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") ]]; then
+        elif [[ ("$p" == "--suffix") || ("$p" == "--prefix") || ("$p" == "--suffix-unchecked") || ("$p" == "--prefix-unchecked") ]]; then
             varName="${params[$((n + 1))]}"
             separator="${params[$((n + 2))]}"
             value="${params[$((n + 3))]}"
diff --git a/pkgs/by-name/lu/luakit/package.nix b/pkgs/by-name/lu/luakit/package.nix
index be9fbcc3be63..dd47bd2dd917 100644
--- a/pkgs/by-name/lu/luakit/package.nix
+++ b/pkgs/by-name/lu/luakit/package.nix
@@ -77,8 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     ''
       gappsWrapperArgs+=(
         --prefix XDG_CONFIG_DIRS : "$out/etc/xdg"
-        --prefix LUA_PATH ';' "${luaKitPath};$LUA_PATH"
-        --prefix LUA_CPATH ';' "$LUA_CPATH"
+        --prefix-unchecked LUA_PATH ';' "${luaKitPath};$LUA_PATH"
+        --prefix-unchecked LUA_CPATH ';' "$LUA_CPATH"
       )
     '';
 
diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index 580eb215f9dd..0efd23522fc2 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -35,7 +35,11 @@ assertExecutable() {
 # --append-flags ARGS    : append the whitespace-separated list of arguments ARGS to the invocation of the executable
 
 # --prefix          ENV SEP VAL   : suffix/prefix ENV with VAL, separated by SEP
-# --suffix
+# --suffix                          (VAL must not introduce an empty segment, e.g. a
+#                                   leading/trailing/doubled SEP, see GHSA-p7v3-pr2c-8584)
+# --prefix-unchecked ENV SEP VAL  : like --prefix/--suffix, without the empty segment check.
+# --suffix-unchecked                Only for variables where an empty segment is useful and safe
+#                                   (e.g. LUA_PATH, where `;;` stands for the default path)
 
 # To troubleshoot a binary wrapper after you compiled it,
 # use the `strings` command or open the binary file in a text editor.
@@ -121,8 +125,9 @@ makeCWrapper() {
                 n=$((n + 1))
                 [ $n -ge "$length" ] && main="$main#error makeCWrapper: $p takes 1 argument"$'\n'
             ;;
-            --prefix)
+            --prefix|--prefix-unchecked)
                 cmd=$(setEnvPrefix "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")
+                [ "$p" = --prefix-unchecked ] || cmd+=$(assertNoEmptySegment "$p" "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")
                 main="$main$cmd"$'\n'
                 uses_sep_surround_check=1
                 uses_prefix=1
@@ -134,8 +139,9 @@ makeCWrapper() {
                 n=$((n + 3))
                 [ $n -ge "$length" ] && main="$main#error makeCWrapper: $p takes 3 arguments"$'\n'
             ;;
-            --suffix)
+            --suffix|--suffix-unchecked)
                 cmd=$(setEnvSuffix "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")
+                [ "$p" = --suffix-unchecked ] || cmd+=$(assertNoEmptySegment "$p" "${params[n + 1]}" "${params[n + 2]}" "${params[n + 3]}")
                 main="$main$cmd"$'\n'
                 uses_sep_surround_check=1
                 uses_suffix=1
@@ -263,7 +269,6 @@ setEnvPrefix() {
     val=$(escapeStringLiteral "$3")
     printf '%s' "set_env_prefix(\"$env\", \"$sep\", \"$val\");"
     assertValidEnvName "$1"
-    assertNoEmptySegment "--prefix" "$1" "$2" "$3"
 }
 
 # suffix ENV SEP VAL
@@ -274,7 +279,6 @@ setEnvSuffix() {
     val=$(escapeStringLiteral "$3")
     printf '%s' "set_env_suffix(\"$env\", \"$sep\", \"$val\");"
     assertValidEnvName "$1"
-    assertNoEmptySegment "--suffix" "$1" "$2" "$3"
 }
 
 # setEnv KEY VALUE
@@ -330,17 +334,8 @@ assertValidEnvName() {
 assertNoEmptySegment() {
     local flag="$1" env="$2" sep="$3" val="$4"
     [ -n "$sep" ] || return 0
-    case "$env" in
-        # In Lua the loader will substitute the default paths or just ignore the empty segment
-        # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L274
-        # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L475
-        LUA_PATH|LUA_CPATH|LUA_PATH_*|LUA_CPATH_*) return 0 ;;
-        # In ASDF an empty segment uses the user/system configuration and defaults
-        # https://asdf.common-lisp.dev/asdf.html#Shell_002dfriendly-syntax-for-configuration
-        CL_SOURCE_REGISTRY|ASDF_OUTPUT_TRANSLATIONS) return 0 ;;
-    esac
     if [[ "$sep$val$sep" == *"$sep$sep"* ]]; then
-        printf '\n%s\n' "#error $flag $env would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled \`$sep\`). This is interpreted as \"search the current directory\" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != [])."
+        printf '\n%s\n' "#error $flag $env would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled \`$sep\`). This is interpreted as \"search the current directory\" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != []), or use $flag-unchecked if an empty segment is useful and safe for $env."
     fi
 }
 
@@ -508,11 +503,11 @@ formatArgs() {
                 formatArgsLine 1 "$@"
                 shift 1
             ;;
-            --prefix)
+            --prefix|--prefix-unchecked)
                 formatArgsLine 3 "$@"
                 shift 3
             ;;
-            --suffix)
+            --suffix|--suffix-unchecked)
                 formatArgsLine 3 "$@"
                 shift 3
             ;;
diff --git a/pkgs/by-name/mu/mudlet/package.nix b/pkgs/by-name/mu/mudlet/package.nix
index a9469de076dd..1aae6c42ef95 100644
--- a/pkgs/by-name/mu/mudlet/package.nix
+++ b/pkgs/by-name/mu/mudlet/package.nix
@@ -92,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     qtWrapperArgs+=(--set LUA_CPATH "${luaEnv}/lib/lua/${lua5_1.luaversion}/?.so")
-    qtWrapperArgs+=(--prefix LUA_PATH : "$NIX_LUA_PATH")
     ${lib.optionalString withDiscordRpc ''
       qtWrapperArgs+=(--prefix ${libPathVar} : "${lib.makeLibraryPath [ discord-rpc ]}")
     ''}
diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
index 13d6dd6c625c..6ac752289c39 100644
--- a/pkgs/development/interpreters/lua-5/wrap.sh
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -47,8 +47,8 @@ wrapLuaProgramsIn() {
     # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
     local -a wrap_args=("$f"
       --prefix PATH ':' "$program_PATH"
-      --prefix LUA_PATH ';' "$LUA_PATH"
-      --prefix LUA_CPATH ';' "$LUA_CPATH"
+      --prefix-unchecked LUA_PATH ';' "$LUA_PATH"
+      --prefix-unchecked LUA_CPATH ';' "$LUA_CPATH"
     )
 
     # Add any additional arguments provided by makeWrapperArgs
diff --git a/pkgs/development/interpreters/lua-5/wrapper.nix b/pkgs/development/interpreters/lua-5/wrapper.nix
index 09399efc95ca..7db5a0a0e405 100644
--- a/pkgs/development/interpreters/lua-5/wrapper.nix
+++ b/pkgs/development/interpreters/lua-5/wrapper.nix
@@ -51,9 +51,9 @@ let
                   nix_debug "Making wrapper $prg"
                   makeWrapper "$path/bin/$prg" "$out/bin/$prg" \
                     --set-default LUA_PATH ";;" \
-                    --suffix LUA_PATH ';' "$LUA_PATH" \
+                    --suffix-unchecked LUA_PATH ';' "$LUA_PATH" \
                     --set-default LUA_CPATH ";;" \
-                    --suffix LUA_CPATH ';' "$LUA_CPATH" \
+                    --suffix-unchecked LUA_CPATH ';' "$LUA_CPATH" \
                     ${lib.concatStringsSep " " makeWrapperArgs}
                 fi
               fi
diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
index be418d13f9a9..9e26c871a6ac 100644
--- a/pkgs/development/lisp-modules/nix-cl.nix
+++ b/pkgs/development/lisp-modules/nix-cl.nix
@@ -374,8 +374,8 @@ let
           )
           if [ -n "$CL_SOURCE_REGISTRY" ]; then
             wrapperArgs+=(
-              --prefix CL_SOURCE_REGISTRY : "$CL_SOURCE_REGISTRY:"
-              --prefix ASDF_OUTPUT_TRANSLATIONS : "$(echo $CL_SOURCE_REGISTRY | sed s,//:,::,g):"
+              --prefix-unchecked CL_SOURCE_REGISTRY : "$CL_SOURCE_REGISTRY:"
+              --prefix-unchecked ASDF_OUTPUT_TRANSLATIONS : "$(echo $CL_SOURCE_REGISTRY | sed s,//:,::,g):"
             )
           fi
           if [ -n "$LD_LIBRARY_PATH" ]; then
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 7d2e4b1a7cd2..1be690f86a75 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -60,6 +60,8 @@ let
       "prefix"
       "suffix"
       "prefix-dedup-last"
+      "prefix-unchecked"
+      "empty-segment"
     ] makeGoldenTest
     // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
       cross =
diff --git a/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c b/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c
new file mode 100644
index 000000000000..6c7f108b00cc
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.c
@@ -0,0 +1,95 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+int is_surrounded_by_sep(char *env, char *ptr, unsigned long len, char *sep) {
+  unsigned long sep_len = strlen(sep);
+
+  // Check left side (if not at start)
+  if (env != ptr) {
+    if (ptr - env < sep_len)
+      return 0;
+    if (strncmp(sep, ptr - sep_len, sep_len) != 0) {
+      return 0;
+    }
+  }
+  // Check right side (if not at end)
+  char *end_ptr = ptr + len;
+  if (*end_ptr != '\0') {
+    if (strncmp(sep, ptr + len, sep_len) != 0) {
+      return 0;
+    }
+  }
+
+  return 1;
+}
+
+void set_env_prefix(char *env, char *sep, char *prefix) {
+  char *existing_env = getenv(env);
+  if (existing_env) {
+    char *val;
+
+    char *existing_prefix = strstr(existing_env, prefix);
+    unsigned long prefix_len = strlen(prefix);
+    // If the prefix already exists, remove the original
+    if (existing_prefix && is_surrounded_by_sep(existing_env, existing_prefix, prefix_len, sep)) {
+      if (existing_env == existing_prefix) {
+        return;
+      }
+      unsigned long sep_len = strlen(sep);
+      int n_before = existing_prefix - existing_env - sep_len;
+      assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                              n_before, existing_env,
+                              existing_prefix + prefix_len));
+    } else {
+      assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing_env));
+    }
+    assert_success(setenv(env, val, 1));
+    free(val);
+  } else {
+    assert_success(setenv(env, prefix, 1));
+  }
+}
+
+void set_env_suffix(char *env, char *sep, char *suffix) {
+  char *existing_env = getenv(env);
+  if (existing_env) {
+    char *val;
+
+    char *existing_suffix = strstr(existing_env, suffix);
+    unsigned long suffix_len = strlen(suffix);
+    // If the suffix already exists, remove the original
+    if (existing_suffix && is_surrounded_by_sep(existing_env, existing_suffix, suffix_len, sep)) {
+      char *end_ptr = existing_suffix + suffix_len;
+      if (*end_ptr == '\0') {
+        return;
+      }
+      unsigned long sep_len = strlen(sep);
+      int n_before = existing_suffix - existing_env;
+      assert_success(asprintf(&val, "%.*s%s%s%s",
+                              n_before, existing_env,
+                              existing_suffix + suffix_len + sep_len,
+                              sep, suffix));
+    } else {
+      assert_success(asprintf(&val, "%s%s%s", existing_env, sep, suffix));
+    }
+    assert_success(setenv(env, val, 1));
+    free(val);
+  } else {
+    assert_success(setenv(env, suffix, 1));
+  }
+}
+
+int main(int argc, char **argv) {
+    set_env_prefix("PATH", ":", "/usr/bin:");
+    #error --prefix PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != []), or use --prefix-unchecked if an empty segment is useful and safe for PATH.
+    set_env_suffix("PATH", ":", "");
+    #error --suffix PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https://github.com/NixOS/nixpkgs/security/advisories/GHSA-p7v3-pr2c-8584. Guard the value with e.g. lib.optionalString (list != []), or use --suffix-unchecked if an empty segment is useful and safe for PATH.
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.cmdline b/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.cmdline
new file mode 100644
index 000000000000..512803e19d11
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/empty-segment/empty-segment.cmdline
@@ -0,0 +1,2 @@
+    --prefix PATH : '/usr/bin:' \
+    --suffix PATH : ''
diff --git a/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.c b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.c
new file mode 100644
index 000000000000..633c3d1ea7c1
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.c
@@ -0,0 +1,93 @@
+#define _GNU_SOURCE         /* See feature_test_macros(7) */
+#include <unistd.h>
+#include <stdlib.h>
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#define assert_success(e) do { if ((e) < 0) { perror(#e); abort(); } } while (0)
+
+int is_surrounded_by_sep(char *env, char *ptr, unsigned long len, char *sep) {
+  unsigned long sep_len = strlen(sep);
+
+  // Check left side (if not at start)
+  if (env != ptr) {
+    if (ptr - env < sep_len)
+      return 0;
+    if (strncmp(sep, ptr - sep_len, sep_len) != 0) {
+      return 0;
+    }
+  }
+  // Check right side (if not at end)
+  char *end_ptr = ptr + len;
+  if (*end_ptr != '\0') {
+    if (strncmp(sep, ptr + len, sep_len) != 0) {
+      return 0;
+    }
+  }
+
+  return 1;
+}
+
+void set_env_prefix(char *env, char *sep, char *prefix) {
+  char *existing_env = getenv(env);
+  if (existing_env) {
+    char *val;
+
+    char *existing_prefix = strstr(existing_env, prefix);
+    unsigned long prefix_len = strlen(prefix);
+    // If the prefix already exists, remove the original
+    if (existing_prefix && is_surrounded_by_sep(existing_env, existing_prefix, prefix_len, sep)) {
+      if (existing_env == existing_prefix) {
+        return;
+      }
+      unsigned long sep_len = strlen(sep);
+      int n_before = existing_prefix - existing_env - sep_len;
+      assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                              n_before, existing_env,
+                              existing_prefix + prefix_len));
+    } else {
+      assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing_env));
+    }
+    assert_success(setenv(env, val, 1));
+    free(val);
+  } else {
+    assert_success(setenv(env, prefix, 1));
+  }
+}
+
+void set_env_suffix(char *env, char *sep, char *suffix) {
+  char *existing_env = getenv(env);
+  if (existing_env) {
+    char *val;
+
+    char *existing_suffix = strstr(existing_env, suffix);
+    unsigned long suffix_len = strlen(suffix);
+    // If the suffix already exists, remove the original
+    if (existing_suffix && is_surrounded_by_sep(existing_env, existing_suffix, suffix_len, sep)) {
+      char *end_ptr = existing_suffix + suffix_len;
+      if (*end_ptr == '\0') {
+        return;
+      }
+      unsigned long sep_len = strlen(sep);
+      int n_before = existing_suffix - existing_env;
+      assert_success(asprintf(&val, "%.*s%s%s%s",
+                              n_before, existing_env,
+                              existing_suffix + suffix_len + sep_len,
+                              sep, suffix));
+    } else {
+      assert_success(asprintf(&val, "%s%s%s", existing_env, sep, suffix));
+    }
+    assert_success(setenv(env, val, 1));
+    free(val);
+  } else {
+    assert_success(setenv(env, suffix, 1));
+  }
+}
+
+int main(int argc, char **argv) {
+    set_env_prefix("LUA_PATH", ";", "/usr/share/lua/?.lua;;");
+    set_env_suffix("LUA_CPATH", ";", "");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.cmdline b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.cmdline
new file mode 100644
index 000000000000..09e5c21aa447
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.cmdline
@@ -0,0 +1,2 @@
+    --prefix-unchecked LUA_PATH ';' '/usr/share/lua/?.lua;;' \
+    --suffix-unchecked LUA_CPATH ';' ''
diff --git a/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.env b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.env
new file mode 100644
index 000000000000..211df5b80104
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-unchecked/prefix-unchecked.env
@@ -0,0 +1,4 @@
+LUA_PATH=/usr/share/lua/?.lua;;
+LUA_CPATH=
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-wrapper/default.nix b/pkgs/test/make-wrapper/default.nix
index cf2bf1aed7e8..a530c2863f4a 100644
--- a/pkgs/test/make-wrapper/default.nix
+++ b/pkgs/test/make-wrapper/default.nix
@@ -173,6 +173,19 @@ runCommand "make-wrapper-test"
           "bar"
         ];
       })
+      (mkWrapperBinary {
+        name = "test-prefix-and-suffix-unchecked";
+        args = [
+          "--prefix-unchecked"
+          "VAR"
+          ":"
+          "foo"
+          "--suffix-unchecked"
+          "VAR"
+          ":"
+          "bar"
+        ];
+      })
       (mkWrapperBinary {
         name = "test-prefix-multi";
         args = [
@@ -283,6 +296,7 @@ runCommand "make-wrapper-test"
     + mkTest "VAR=abc:foo test-suffix" "VAR=abc:foo"
     # --prefix in combination with --suffix
     + mkTest "VAR=abc test-prefix-and-suffix" "VAR=foo:abc:bar"
+    + mkTest "VAR=abc test-prefix-and-suffix-unchecked" "VAR=foo:abc:bar"
 
     # --suffix-each works
     + mkTest "VAR=abc test-suffix-each" "VAR=abc:foo:bar:def"
