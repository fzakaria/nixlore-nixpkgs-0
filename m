From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: parallelize build_bin via Makefile jobserver
Date: Thu, 26 Mar 2026 18:10:00 +0000
Message-ID: <503809.r4016329685@nixpkgs.nixlore.dev>
In-Reply-To: <503809@nixpkgs.nixlore.dev>
References: <503809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503809#pullrequestreview-4016329685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a correctness issue: the generated Makefile uses binary names directly as targets without `.PHONY`. If a file or directory in the crate source root matches a binary name (e.g. a crate with a `cli` binary and a `cli/` directory), **make silently skips the build** and the derivation "succeeds" with a missing binary. It also breaks if a binary is literally named `all` or contains make metachars (`$`, `:`, `#`).

Fix: synthetic numeric `.PHONY` targets + `$` escaping in recipe args. Verified against `tests.buildRustCrate` and a manual repro with colliding filenames.

I don't have push access to this fork — patch below, or cherry-pick from `Mic92/nixpkgs@a23569b57658`:

patch
```diff
From a23569b57658581080c8dc4f3fa22bec0d1711a4 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
Date: Thu, 26 Mar 2026 19:08:00 +0100
Subject: [PATCH] build-rust-crate: use synthetic .PHONY targets in generated
 Makefile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile generated for parallel binary builds used the binary names
directly as make targets. This caused make to silently skip a build
whenever a file or directory with the same name existed in the crate
source root — e.g. a crate with a `cli` binary and a `cli/` directory
would "succeed" without producing the binary.

Using the binary name as a target also risked collision with the `all`
meta-target and with make metacharacters (`$`, `:`, `#`) in user-supplied
crateName or bin.path values.

Switch to synthetic numeric targets (b0, b1, …) declared .PHONY, and
escape `$` in the recipe arguments. The targets are only dependency-graph
nodes; they need not match the binary name.

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 .../rust/build-rust-crate/build-crate.nix       | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 34c94e24cf6a..6053d336330b 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -170,12 +170,21 @@ in
     export -f build_bin build_bin_test echo_build_heading noisily echo_colored echo_error
     # Generate a Makefile and pipe it to make, which handles parallel execution
     # and the jobserver protocol natively so rustc invocations share a token pool.
+    # Targets use synthetic names (b0, b1, …) and are declared .PHONY so that a
+    # file/dir in the source tree matching a binary name cannot cause make to
+    # skip the build, and so that binary names never collide with make syntax
+    # or the `all` target.
     {
-      printf 'SHELL = %s\nall:' "$BASH"
-      for _n in "''${!BINS[@]}"; do printf ' %s' "$_n"; done
-      printf '\n'
+      printf 'SHELL = %s\n' "$BASH"
+      _i=0
       for _n in "''${!BINS[@]}"; do
-        printf '%s:\n\t${build_bin} "%s" "%s"\n' "$_n" "$_n" "''${BINS[$_n]}"
+        # Escape `$` for make; other metachars are confined to the quoted
+        # recipe string where only `$` is special to make.
+        _en=''${_n//\$/\$\$}
+        _ep=''${BINS[$_n]//\$/\$\$}
+        printf '.PHONY: b%d\nall: b%d\nb%d:\n\t${build_bin} "%s" "%s"\n' \
+          "$_i" "$_i" "$_i" "$_en" "$_ep"
+        _i=$((_i + 1))
       done
     } | make --no-print-directory -j"''${NIX_BUILD_CORES:-1}" -f -
   fi
-- 
2.53.0

```
