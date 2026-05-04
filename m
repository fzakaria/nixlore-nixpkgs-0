From: "Henrik Lievonen" <henrik.lievonen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cc-wrapper: Use array substitution
Date: Mon, 04 May 2026 17:14:04 +0000
Message-ID: <516579.patch.a0f43a02ddbf@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579/commits/a0f43a02ddbfb0c58149c24bab633c03bad0e8e7
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: andersk@mit.edu
---
 pkgs/build-support/wrapper-common/utils.bash | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 98a800918f93..63b097c392f4 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -212,18 +212,17 @@ resolveLibDir() {
 }
 
 # Wrap the argument in double quotes and escape all backslashes and double
-# quotes. This is used by CC wrappers to construct a response file to pass
-# many arguments to the compiler.
+# quotes. This is used by CC and LD wrappers to construct a response file to
+# pass many arguments to the compiler.
 #
-# The conversion is done manually instead of `printf "%q\n"` or alike as
-# they tend to produce locale-dependent output while the argument parsing of
-# CC binaries is locale-independent (Clang and GCC checked).
+# The conversion is done using string replacement instead of `printf "%q\n"` or
+# alike as they tend to produce locale-dependent output while the argument
+# parsing of CC binaries is locale-independent (Clang and GCC checked).
 # E.g. with LC_ALL=C, `printf "%q\n"` escapes non-ascii characters using
 # octal notation, but the CC binaries do not correctly de-escape them.
 function escapeResponseArgs() {
-    for i in "$@"; do
-        echo '"'"${i//[\\\"]/\\&}"'"'
-    done
+  local LC_ALL=C
+  (( $# == 0 )) || printf '"%s"\n' "${@//[\\\"]/\\&}"
 }
 
 checkLinkType() {
