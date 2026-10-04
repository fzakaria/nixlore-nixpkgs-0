From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Sun, 04 Oct 2026 15:21:37 +0000
Message-ID: <570190.patch.0842db442be3@nixpkgs.nixlore.dev>
In-Reply-To: <570190@nixpkgs.nixlore.dev>
References: <570190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570190/commits/0842db442be34847be76a45b11df90c5c7a60459
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 22 dropped the `__has_include(<sys/auxv.h>)` guards from the
AArch64 LSE-atomics and FMV feature detection in compiler-rt's builtins
(llvm/llvm-project#161751, released in 22.1.0). The no-libc variant of
compiler-rt, which libcxx and the libc++ clang wrappers are built with,
has no libc headers, so lib/builtins/cpu_model/aarch64.c fails with

    fatal error: 'sys/auxv.h' file not found

and llvmPackages_22.{compiler-rt-no-libc,libcxx,libcxxClang,clangUseLLVM}
cannot be built on aarch64-linux; the same holds for llvmPackages_23 and
llvmPackages_git. Hydra has no aarch64-linux build of any of these jobs,
while the llvmPackages_21 ones build.

Restore the LLVM 21 behaviour for the no-libc build: guard both
`#elif defined(__linux__)` branches with `__has_include(<sys/auxv.h>)`,
so LSE detection is skipped and __aarch64_have_lse_atomics stays false
without a libc, as it did in 21. The FMV branch is already compiled out
in this configuration by COMPILER_RT_DISABLE_AARCH64_FMV (ded560caff58).
The substitution applies unchanged to 22.1.8, 23.1.0 and the git
snapshot.

Only compiler-rt-no-libc and what is built on top of it change, and only
on aarch64-linux: compiler-rt (with libc), clang, libllvm, lld and the
stdenv keep their derivations, and nothing changes on x86_64-linux. The
gate includes isLinux because Darwin builds compiler-rt-no-libc without
a libc as well but never takes the __linux__ branches; without it every
llvmPackages_{22,23} derivation on aarch64-darwin would rebuild for no
effect.

Fixes #495155.

Assisted-by: Claude Code (Claude Fable 5.1)
(cherry picked from commit 8c59070cfe9e4b4c6c96747d376fd286b4e6751a)
---
 .../llvm/common/compiler-rt/default.nix         | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index 12e989a2b0d5..6d476ac3f037 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -233,6 +233,23 @@ stdenv.mkDerivation (finalAttrs: {
         substituteInPlace lib/builtins/int_util.c \
           --replace-fail "#include <stdlib.h>" ""
       ''
+      +
+        lib.optionalString
+          (
+            stdenv.hostPlatform.isLinux
+            && stdenv.hostPlatform.isAarch64
+            && lib.versionAtLeast release_version "22"
+          )
+          # LLVM 22 dropped the __has_include guard around <sys/auxv.h> in the
+          # AArch64 LSE/FMV feature detection (llvm/llvm-project#161751). Without
+          # a libc the header does not exist, so restore the LLVM 21 behaviour:
+          # skip the auxv-based detection and leave __aarch64_have_lse_atomics
+          # false. Only the __linux__ branches are touched, so keep the Darwin
+          # derivations (built without a libc too) unchanged.
+          ''
+            substituteInPlace lib/builtins/cpu_model/aarch64.c \
+              --replace-fail "#elif defined(__linux__)" "#elif defined(__linux__) && __has_include(<sys/auxv.h>)"
+          ''
       + (lib.optionalString (!stdenv.hostPlatform.isFreeBSD)
         # On FreeBSD, assert/static_assert are macros and allowing them to be implicitly declared causes link errors.
         # see description above for why we're nuking assert.h normally but that doesn't work here.
