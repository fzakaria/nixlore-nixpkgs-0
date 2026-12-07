From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper,bintools-wrapper: quote response files correctly
Date: Mon, 07 Dec 2026 19:38:03 +0000
Message-ID: <598900.patch.d1163e6e0151@nixpkgs.nixlore.dev>
In-Reply-To: <598900@nixpkgs.nixlore.dev>
References: <598900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598900/commits/d1163e6e0151cfe70bbbd9e3e032de46c5e30bae
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the wrappers would write response files using 'printf %q',
but that is meant for shell quoting: it would generate `$'...'` for
control characters and invalid UTF-8. This string format isn't
implemented by most compilers.

Instead, just double-quote the arguments (escaping backslash and
double-quote). GCC, binutils/libiberty, LLVM, ld64 all understand that.

Assisted-by: Claude Opus 5.5
---
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh |  4 ++--
 pkgs/build-support/cc-wrapper/cc-wrapper.sh       |  4 ++--
 pkgs/build-support/wrapper-common/utils.bash      | 15 +++++++++++++++
 3 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index dd751666a1c9..74909b638b24 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -272,10 +272,10 @@ PATH="$path_backup"
 if (( "${NIX_LD_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     responseFile=$(@mktemp@ "${TMPDIR:-/tmp}/ld-params.XXXXXX")
     trap '@rm@ -f -- "$responseFile"' EXIT
-    printf "%q\n" \
+    writeResponseFile "$responseFile" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
-       ${extraAfter+"${extraAfter[@]}"} > "$responseFile"
+       ${extraAfter+"${extraAfter[@]}"}
     @prog@ "@$responseFile"
 else
     @prog@ \
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 2d36278b59fa..f172c9e0a2f6 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -274,10 +274,10 @@ export PATH="$path_backup"
 if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
     responseFile=$(@mktemp@ "${TMPDIR:-/tmp}/cc-params.XXXXXX")
     trap '@rm@ -f -- "$responseFile"' EXIT
-    printf "%q\n" \
+    writeResponseFile "$responseFile" \
        ${extraBefore+"${extraBefore[@]}"} \
        ${params+"${params[@]}"} \
-       ${extraAfter+"${extraAfter[@]}"} > "$responseFile"
+       ${extraAfter+"${extraAfter[@]}"}
     @prog@ "@$responseFile"
 else
     exec @prog@ \
diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
index 0d3864a9c664..0005a560c0b3 100644
--- a/pkgs/build-support/wrapper-common/utils.bash
+++ b/pkgs/build-support/wrapper-common/utils.bash
@@ -150,6 +150,21 @@ expandResponseParams() {
     done
 }
 
+# Write the arguments to the response file $1, one per line, double-quoted,
+# with backslash and double-quotes escaped. This is the syntax that is
+# understood by response file parsers.
+writeResponseFile() {
+    local file="$1"
+    shift
+    if (( $# == 0 )); then
+        : > "$file"
+        return
+    fi
+    local -a args=("$@")
+    args=("${args[@]//\\/\\\\}")
+    printf '"%s"\n' "${args[@]//\"/\\\"}" > "$file"
+}
+
 # Resolve the path $1 of a library directory, which like the linker
 # takes a relative path from the working directory, to the directory the
 # linker searches, as far as needed to tell whether it is in the store,
