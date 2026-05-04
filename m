From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cc-wrapper: Fix response file escaping
Date: Mon, 04 May 2026 17:14:02 +0000
Message-ID: <516579.patch.0b74bbdba382@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579/commits/0b74bbdba3827f210ecc1d04c03bd5886a0a3d63
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc-wrapper uses response files to pass arguments to the underlying c
compiler. The arguments in these files need to be escaped so that the
compiler can decode them, even if they contain spaces or other special
characters. Currently the cc-wrapper uses `printf %q` to format the
arguments. However, the actual formatting depends on the current locale,
and, in particular, does not necessarily match what the compiler
expectes. Especially this fails when LC_ALL=C, which is the case e.g.
with rusc. After analyzing how GCC and Clang parse these files, it seems
that it is enough to enclose the string in double quotes and escape the
backslashes and double quotes.

GCC argument parsing:
https://github.com/gcc-mirror/gcc/blob/40f567d9cabc5170ed396025d516b93838f4f141/libiberty/argv.c#L211
Clang argument parsing:
https://github.com/llvm/llvm-project/blob/aeb89698843fcf18736eadfe8ab9b327b7a241af/llvm/lib/Support/CommandLine.cpp#L866
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh |  2 +-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh       |  2 +-
 pkgs/build-support/wrapper-common/utils.bash      | 15 +++++++++++++++
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index dd751666a1c9..ca99cdc53ac7 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -272,7 +272,7 @@ PATH="$path_backup"
 if (( "${NIX_LD_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     responseFile=$(@mktemp@ "${TMPDIR:-/tmp}/ld-params.XXXXXX")
     trap '@rm@ -f -- "$responseFile"' EXIT
-    printf "%q\n" \
+    escapeResponseArgs \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
        ${extraAfter+"${extraAfter[@]}"} > "$responseFile"
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 2d36278b59fa..f416a696526d 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -274,7 +274,7 @@ export PATH="$path_backup"
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     responseFile=$(@mktemp@ "${TMPDIR:-/tmp}/cc-params.XXXXXX")
     trap '@rm@ -f -- "$responseFile"' EXIT
-    printf "%q\n" \
+    escapeResponseArgs \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
        ${extraAfter+"${extraAfter[@]}"} > "$responseFile"
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 0d3864a9c664..98a800918f93 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -211,6 +211,21 @@ resolveLibDir() {
     resolvedPath="${resolvedPath:-/}"
 }
 
+# Wrap the argument in double quotes and escape all backslashes and double
+# quotes. This is used by CC wrappers to construct a response file to pass
+# many arguments to the compiler.
+#
+# The conversion is done manually instead of `printf "%q\n"` or alike as
+# they tend to produce locale-dependent output while the argument parsing of
+# CC binaries is locale-independent (Clang and GCC checked).
+# E.g. with LC_ALL=C, `printf "%q\n"` escapes non-ascii characters using
+# octal notation, but the CC binaries do not correctly de-escape them.
+function escapeResponseArgs() {
+    for i in "$@"; do
+        echo '"'"${i//[\\\"]/\\&}"'"'
+    done
+}
+
 checkLinkType() {
     local arg
     type="dynamic"
