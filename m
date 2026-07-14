From: "Archit Gupta" <archit@accelbread.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeBinaryWrapper: fix read past NUL
Date: Tue, 14 Jul 2026 02:00:10 +0000
Message-ID: <541658.patch.22fac5bf675e@nixpkgs.nixlore.dev>
In-Reply-To: <541658@nixpkgs.nixlore.dev>
References: <541658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541658/commits/22fac5bf675e20594531a2652f25c41ffc22c66b
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting a prefix for a path-like environment variable, the
deduplication code in set_env_prefix reads past the NUL byte at the end
of the env val and into the next entry. This corrupts the resultant env
value with data from the next env var, or other data sitting after it.
---
 .../makeBinaryWrapper/make-binary-wrapper.sh  | 12 +++-
 .../combination/combination.c                 | 12 +++-
 pkgs/test/make-binary-wrapper/default.nix     |  1 +
 .../overlength-strings/overlength-strings.c   | 12 +++-
 .../prefix-dedup-last/prefix-dedup-last.c     | 70 +++++++++++++++++++
 .../prefix-dedup-last.cmdline                 |  2 +
 .../prefix-dedup-last/prefix-dedup-last.env   |  3 +
 pkgs/test/make-binary-wrapper/prefix/prefix.c | 12 +++-
 8 files changed, 112 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.c
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.cmdline
 create mode 100644 pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.env

diff --git a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
index 74e72dc859e5..e71abc7a2fb0 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -365,9 +365,15 @@ void set_env_prefix(char *env, char *sep, char *prefix) {
       }
       unsigned long sep_len = strlen(sep);
       int n_before = existing_prefix - existing_env;
-      assert_success(asprintf(&val, \"%s%s%.*s%s\", prefix, sep,
-                              n_before, existing_env,
-                              existing_prefix + prefix_len + sep_len));
+      char *end_ptr = existing_prefix + prefix_len;
+      if (*end_ptr == '\0') {
+        assert_success(asprintf(&val, \"%s%s%.*s\", prefix, sep,
+                                n_before - (int)sep_len, existing_env));
+      } else {
+        assert_success(asprintf(&val, \"%s%s%.*s%s\", prefix, sep,
+                                n_before, existing_env,
+                                existing_prefix + prefix_len + sep_len));
+      }
     } else {
       assert_success(asprintf(&val, \"%s%s%s\", prefix, sep, existing_env));
     }
diff --git a/pkgs/test/make-binary-wrapper/combination/combination.c b/pkgs/test/make-binary-wrapper/combination/combination.c
index ae90263c45a5..f9000645adcc 100644
--- a/pkgs/test/make-binary-wrapper/combination/combination.c
+++ b/pkgs/test/make-binary-wrapper/combination/combination.c
@@ -43,9 +43,15 @@ void set_env_prefix(char *env, char *sep, char *prefix) {
       }
       unsigned long sep_len = strlen(sep);
       int n_before = existing_prefix - existing_env;
-      assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
-                              n_before, existing_env,
-                              existing_prefix + prefix_len + sep_len));
+      char *end_ptr = existing_prefix + prefix_len;
+      if (*end_ptr == '\0') {
+        assert_success(asprintf(&val, "%s%s%.*s", prefix, sep,
+                                n_before - (int)sep_len, existing_env));
+      } else {
+        assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                                n_before, existing_env,
+                                existing_prefix + prefix_len + sep_len));
+      }
     } else {
       assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing_env));
     }
diff --git a/pkgs/test/make-binary-wrapper/default.nix b/pkgs/test/make-binary-wrapper/default.nix
index 715b28f912e4..7d2e4b1a7cd2 100644
--- a/pkgs/test/make-binary-wrapper/default.nix
+++ b/pkgs/test/make-binary-wrapper/default.nix
@@ -59,6 +59,7 @@ let
       "overlength-strings"
       "prefix"
       "suffix"
+      "prefix-dedup-last"
     ] makeGoldenTest
     // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
       cross =
diff --git a/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
index 6a5107d5a4de..c8583d5f2fbf 100644
--- a/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
+++ b/pkgs/test/make-binary-wrapper/overlength-strings/overlength-strings.c
@@ -43,9 +43,15 @@ void set_env_prefix(char *env, char *sep, char *prefix) {
       }
       unsigned long sep_len = strlen(sep);
       int n_before = existing_prefix - existing_env;
-      assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
-                              n_before, existing_env,
-                              existing_prefix + prefix_len + sep_len));
+      char *end_ptr = existing_prefix + prefix_len;
+      if (*end_ptr == '\0') {
+        assert_success(asprintf(&val, "%s%s%.*s", prefix, sep,
+                                n_before - (int)sep_len, existing_env));
+      } else {
+        assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                                n_before, existing_env,
+                                existing_prefix + prefix_len + sep_len));
+      }
     } else {
       assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing_env));
     }
diff --git a/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.c b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.c
new file mode 100644
index 000000000000..c35e120a53ac
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.c
@@ -0,0 +1,70 @@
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
+      int n_before = existing_prefix - existing_env;
+      char *end_ptr = existing_prefix + prefix_len;
+      if (*end_ptr == '\0') {
+        assert_success(asprintf(&val, "%s%s%.*s", prefix, sep,
+                                n_before - (int)sep_len, existing_env));
+      } else {
+        assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                                n_before, existing_env,
+                                existing_prefix + prefix_len + sep_len));
+      }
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
+int main(int argc, char **argv) {
+    putenv("PATH=/usr/bin:/usr/local/bin");
+    set_env_prefix("PATH", ":", "/usr/local/bin");
+    argv[0] = "/send/me/flags";
+    return execv("/send/me/flags", argv);
+}
diff --git a/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.cmdline b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.cmdline
new file mode 100644
index 000000000000..ec2d43b44031
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.cmdline
@@ -0,0 +1,2 @@
+--set PATH /usr/bin:/usr/local/bin \
+--prefix PATH : /usr/local/bin
diff --git a/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.env b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.env
new file mode 100644
index 000000000000..6f8f684af379
--- /dev/null
+++ b/pkgs/test/make-binary-wrapper/prefix-dedup-last/prefix-dedup-last.env
@@ -0,0 +1,3 @@
+PATH=/usr/local/bin:/usr/bin
+CWD=SUBST_CWD
+SUBST_ARGV0
diff --git a/pkgs/test/make-binary-wrapper/prefix/prefix.c b/pkgs/test/make-binary-wrapper/prefix/prefix.c
index 205ecd0dcaef..e021d1a7ceeb 100644
--- a/pkgs/test/make-binary-wrapper/prefix/prefix.c
+++ b/pkgs/test/make-binary-wrapper/prefix/prefix.c
@@ -43,9 +43,15 @@ void set_env_prefix(char *env, char *sep, char *prefix) {
       }
       unsigned long sep_len = strlen(sep);
       int n_before = existing_prefix - existing_env;
-      assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
-                              n_before, existing_env,
-                              existing_prefix + prefix_len + sep_len));
+      char *end_ptr = existing_prefix + prefix_len;
+      if (*end_ptr == '\0') {
+        assert_success(asprintf(&val, "%s%s%.*s", prefix, sep,
+                                n_before - (int)sep_len, existing_env));
+      } else {
+        assert_success(asprintf(&val, "%s%s%.*s%s", prefix, sep,
+                                n_before, existing_env,
+                                existing_prefix + prefix_len + sep_len));
+      }
     } else {
       assert_success(asprintf(&val, "%s%s%s", prefix, sep, existing_env));
     }
