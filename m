From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-rust-crate: parallelize build_bin via Makefile jobserver
Date: Thu, 26 Mar 2026 17:54:31 +0000
Message-ID: <503809.patch.365abadbdde0@nixpkgs.nixlore.dev>
In-Reply-To: <503809@nixpkgs.nixlore.dev>
References: <503809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503809/commits/365abadbdde0941ca0302aa777032af150c44c94
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Collect binary targets into a bash associative array (name→path), then
generate a Makefile on the fly and pipe it to `make -j`. Make handles
parallel execution and the jobserver protocol natively, so rustc
invocations share the same token pool via MAKEFLAGS.

Also fix build_bin error propagation: add `|| return 1` to the rustc
invocation so failures are not silently swallowed when the crate name
has no hyphens and the mv rename is skipped.
---
 .../rust/build-rust-crate/build-crate.nix     | 25 ++++++++++++++++---
 .../rust/build-rust-crate/lib.sh              |  2 +-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index d5b7166207fa..7006fd3b4c49 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -162,6 +162,8 @@ in
     fi
   ''}
 
+  declare -A BINS
+
   ${lib.optionalString (lib.length crateBin > 0) (
     lib.concatMapStringsSep "\n" (
       bin:
@@ -188,7 +190,7 @@ in
                 BIN_PATH='${bin.path}'
               ''
           }
-            ${build_bin} "$BIN_NAME" "$BIN_PATH"
+            BINS["$BIN_NAME"]="$BIN_PATH"
         ''
       else
         ''
@@ -222,13 +224,30 @@ in
   ${lib.optionalString (lib.length crateBin == 0 && !hasCrateBin) ''
     if [[ -e src/main.rs ]]; then
       mkdir -p target/bin
-      ${build_bin} ${crateName} src/main.rs
+      BINS["${crateName}"]="src/main.rs"
     fi
     for i in src/bin/*.rs; do #*/
       mkdir -p target/bin
-      ${build_bin} "$(basename $i .rs)" "$i"
+      BINS["$(basename $i .rs)"]="$i"
     done
   ''}
+
+  if [[ ''${#BINS[@]} -gt 0 ]]; then
+    export BIN_RUSTC_OPTS LINK EXTRA_LINK_ARGS EXTRA_LINK_ARGS_BINS EXTRA_LIB \
+           BUILD_OUT_DIR EXTRA_BUILD EXTRA_FEATURES EXTRA_RUSTC_FLAGS CAP_LINTS
+    export -f build_bin build_bin_test echo_build_heading noisily echo_colored echo_error
+    # Generate a Makefile and pipe it to make, which handles parallel execution
+    # and the jobserver protocol natively so rustc invocations share a token pool.
+    {
+      printf 'SHELL = %s\nall:' "$BASH"
+      for _n in "''${!BINS[@]}"; do printf ' %s' "$_n"; done
+      printf '\n'
+      for _n in "''${!BINS[@]}"; do
+        printf '%s:\n\t${build_bin} "%s" "%s"\n' "$_n" "$_n" "''${BINS[$_n]}"
+      done
+    } | make --no-print-directory -j"''${NIX_BUILD_CORES:-1}" -f -
+  fi
+
   # Remove object files to avoid "wrong ELF type"
   find target -type f -name "*.o" -print0 | xargs -0 rm -f
   runHook postBuild
diff --git a/pkgs/build-support/rust/build-rust-crate/lib.sh b/pkgs/build-support/rust/build-rust-crate/lib.sh
index 4d736302a0c9..28da36666dad 100644
--- a/pkgs/build-support/rust/build-rust-crate/lib.sh
+++ b/pkgs/build-support/rust/build-rust-crate/lib.sh
@@ -58,7 +58,7 @@ build_bin() {
     $EXTRA_BUILD \
     $EXTRA_FEATURES \
     $EXTRA_RUSTC_FLAGS \
-    --color ${colors} \
+    --color ${colors} || return 1
 
   if [ "$crate_name_" != "$crate_name" ]; then
     if [ -f "$out_dir/$crate_name_.wasm" ]; then
