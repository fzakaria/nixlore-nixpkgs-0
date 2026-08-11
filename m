From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gcc/ng: add `gccWithLibgcc`, the compiler for the libc bootstrap step
Date: Tue, 11 Aug 2026 00:15:58 +0000
Message-ID: <551313.patch.3f8e1ff98b90@nixpkgs.nixlore.dev>
In-Reply-To: <551313@nixpkgs.nixlore.dev>
References: <551313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551313/commits/3f8e1ff98b9089b1197bf5e53f78ea46a86d7822
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package set offered two compilers either side of a gap:

- `gccNoLibgcc`  — no libgcc, no libc. Builds libgcc.
- `gccWithLibc`  — libgcc *and* libc. Builds libssp and everything above.

Nothing in between, and the missing stage is the one a libc is compiled
with. A libc's own sources call into libgcc — 128-bit and soft-float
helpers, `__stack_chk`-adjacent bits, unwinder support — so
`gccNoLibgcc` cannot compile it. `gccWithLibc` obviously cannot either:
it is defined in terms of the libc that does not exist yet. Any platform
bringing up a new libc therefore has no compiler to express the step
with, and the bootstrap simply cannot be written down.

Add `gccWithLibgcc`: libgcc present, libc absent. `binutilsNoLibc` is
what enforces the second half — it supplies the header-only
`preLibcHeaders` rather than a real libc, so the derivation refers to no
libc at all and the dependency cycle stays broken. Verified on a cross
target: the wrapper's `orig-libc` is the headers package, and a
translation unit needing `__udivti3` compiles and links against libgcc.

This is additive; no existing derivation changes.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../compilers/gcc/ng/common/default.nix       | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/compilers/gcc/ng/common/default.nix b/pkgs/development/compilers/gcc/ng/common/default.nix
index 0e040fdb1320..6812f6ffec26 100644
--- a/pkgs/development/compilers/gcc/ng/common/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/default.nix
@@ -181,6 +181,27 @@ makeScopeWithSplicing' {
         stdenv = overrideCC stdenv buildGccPackages.gccNoLibgcc;
       };
 
+      # The bootstrap step between `gccNoLibgcc` and `gccWithLibc`: libgcc is
+      # available, libc is not yet. Compiling a libc needs exactly this — libc's
+      # own sources call into libgcc (integer/floating-point helpers, stack
+      # unwinding), so `gccNoLibgcc` is not enough, while `gccWithLibc` cannot
+      # be used to build the very libc it depends on.
+      #
+      # `binutilsNoLibc` is what keeps libc out: it supplies the header-only
+      # `preLibcHeaders` instead of a real libc, so nothing here refers to a
+      # libc derivation and the cycle stays broken.
+      gccWithLibgcc = wrapCCWith {
+        cc = gccPackages.gcc-unwrapped;
+        libcxx = null;
+        bintools = binutilsNoLibc;
+        extraPackages = [
+          targetGccPackages.libgcc
+        ];
+        nixSupport.cc-cflags = [
+          "-B${targetGccPackages.libgcc}/lib"
+        ];
+      };
+
       gccWithLibc = wrapCCWith {
         cc = gccPackages.gcc-unwrapped;
         libcxx = null;
