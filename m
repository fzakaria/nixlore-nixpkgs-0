From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gccNGPackages: Fix native build
Date: Thu, 13 Aug 2026 01:39:27 +0000
Message-ID: <552087.patch.45254f5c7415@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087/commits/45254f5c7415e0886f7779222df0a44db9af4f89
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fallout from f39d68cbf9b40e5355af59e14928250d3110bfef, which dropped
`--with-sysroot`. Two parts of configure scripts reach the branch we
want only when a sysroot is set or `host != target`, and a native build
has neither, so both went the other way. That commit was verified on
three cross targets, which is why this went unnoticed.

- `gcc`: `--disable-fixincludes`. No host platform headers are exposed to
  gcc, whatever the crossness, so there is nothing for it to fix. Left on it
  falls back to `/usr/include` and stops the build when that is missing.

- `libgcc`: `inhibit_libc` stated outright rather than left to be
  inferred. `gcc/configure` derives it from `host != target` alone, so the
  native pre-libc stage came out `false` and compiled every file against a
  libc that is not there yet.

See the comments for further details.

Note that both flags are passed regardless of crossness (`host !=
target` for GCC, `build != host` for libgcc). This eases
maintainability.

The trickiest part of this is that while it fixed native and fixed the
other crosses, it broke Cygwin! The solution is thankfully a tiny patch
that is already upstream.

Assisted-by: Claude Code (Claude Opus 5)

TEMP
---
 .../compilers/gcc/ng/common/gcc/default.nix   | 32 ++++++++++++++-----
 .../gcc/ng/common/libgcc/default.nix          |  7 ++++
 2 files changed, 31 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 1e6a711b9acc..e0cb63527111 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -91,6 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-54/HzM+aeWq8CTkQu8Pualqc/LgRLS0+8EY8uPUsD+s=";
     })
 
+    # Make --disable-fixinclude compatible with Cygwin
+    (fetchpatch {
+      name = "mingw-drop-obsolete-STMP_FIXINC-override.patch";
+      url = "https://github.com/gcc-mirror/gcc/commit/7fb73dd7bb8aabab1416f0b28e6df45131a8e8ab.diff";
+      hash = "sha256-FmFJISfXt+/TCRcd4rYfwacBiTqu+/OKw0VvLh46Hz0=";
+    })
+
     # Not upstream yet; a follow-up to the series above (drop the `/raw` to
     # read them). They extend that series' `<target>-as` preference to `PATH`,
     # where we put the cross toolchain, so a cross compiler finds its tools
@@ -329,15 +336,24 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-system-zlib"
     "--with-system-libbacktrace"
     "--without-included-gettext"
+
+    # No host platform headers are exposed to gcc, whatever the relationship
+    # between build, host and target. cc-wrapper supplies the target libc
+    # (`-idirafter <libc.dev>/include` and the corresponding `-B`/`-L` flags),
+    # as in the LLVM package set, where `clang` likewise carries no libc
+    # reference (`--without-headers` above). Naming one here --
+    # `--with-sysroot`, `--with-native-system-header-dir` -- would make every
+    # libc change rebuild the compiler, precisely the coupling this split
+    # package set exists to remove.
+    #
+    # So `fixincludes` has nothing to do either: it exists to copy the headers
+    # gcc found and rewrite the ones it knows to be broken. Left on, it falls
+    # back to `/usr/include` and stops the build outright when that is missing.
+    # `limits.h` and `syslimits.h` come from a separate prerequisite and are
+    # unaffected.
+    "--disable-fixincludes"
+
     "--enable-linker-build-id"
-    # Deliberately *no* `--with-sysroot` / `--with-native-system-header-dir`
-    # pointing at the target libc. Baking a libc store path into the compiler
-    # makes every libc change rebuild the compiler, which is precisely the
-    # coupling this split package set exists to remove. cc-wrapper already
-    # supplies the target libc (`-idirafter <libc.dev>/include` and the
-    # corresponding `-B`/`-L` flags), so the compiler proper does not need to
-    # know about it -- exactly as in the LLVM package set, where `clang`
-    # likewise carries no libc reference (`--without-headers` above).
   ]
   ++ lib.optionals enablePlugin [
     "--enable-plugin"
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
index 33e93469e5b9..9fb99bef4ed2 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
@@ -370,6 +370,13 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-vtable-verify"
 
     "--with-system-zlib"
+
+    # State this rather than leave it to be inferred (see below): configure
+    # works it out from `host != target` alone, so a native build of the
+    # pre-libc stage would come out `false` and compile every file against a
+    # libc that is not there yet. A value given here wins, since configure only
+    # defaults it, with `: ${inhibit_libc=false}`.
+    "inhibit_libc=${if libc == null then "true" else "false"}"
   ]
   # `gcc/configure` sets `inhibit_libc=true` when host != target and
   # `$target_header_dir/stdio.h` does not exist. `inhibit_libc` makes
