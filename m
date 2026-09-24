From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{22,23,git}.compiler-rt: fix no-libc build on aarch64-linux
Date: Thu, 24 Sep 2026 19:19:21 +0000
Message-ID: <566346.rc4097534209@nixpkgs.nixlore.dev>
In-Reply-To: <566346.rc4091361921@nixpkgs.nixlore.dev>
References: <566346@nixpkgs.nixlore.dev> <566346.rc4091361921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566346#discussion_r4097534209
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -247,6 +247,17 @@ stdenv.mkDerivation (finalAttrs: {
>          substituteInPlace lib/builtins/int_util.c \
>            --replace-fail "#include <stdlib.h>" ""
>        ''
> +      +
> +        lib.optionalString (stdenv.hostPlatform.isAarch64 && lib.versionAtLeast release_version "22")

It is confined already, just not visibly from the diff context: the new `lib.optionalString` is nested inside the existing `lib.optionalString (!haveLibc) ( … )` block that starts a few lines above (the one with the `int_util.c` substitution), so `compiler-rt-libc` never runs it. On aarch64-linux the `llvmPackages_22.compiler-rt-libc` derivation is byte-identical before and after this PR (`nix-instantiate` gives the same `.drv` for master, the original commit and the current one); the eval's aarch64-linux rebuild list contains only the no-libc side (`compiler-rt-no-libc`, `libcxx`, `libunwind`, the `clangNoLibc*`/`clangUseLLVM`/`libcxxClang` wrappers and their tests).

What the eval did flag, and what I had wrong in the description, is aarch64-darwin: Darwin builds `compiler-rt-no-libc` with `overrideCC darwin.bootstrapStdenv clangNoLibcNoRt`, so `haveLibc` is false there as well and the substitution ran on Darwin too. It is a no-op on Apple (the file's `#elif defined(__linux__)` branches are never selected there), but it changed the no-libc derivation, and `compiler-rt-libc` on Darwin changed transitively because its build compiler (`clangWithLibcAndBasicRtAndLibcxx`) carries that runtime. I have pushed a version that also gates on `stdenv.hostPlatform.isLinux`: on aarch64-darwin every `llvmPackages_{22,23}` derivation is now identical to master, and on aarch64-linux the derivations are identical to the first push, so the builds I did on the Pi still cover exactly this change.

Thanks for the links, and apologies for not searching the issue tracker before opening this: #495155 is this same failure and I should have found and referenced it. I have added "Fixes #495155" and the llvm/llvm-project#127227 context to the description. Until a no-libc-headers build mode exists upstream (llvm/llvm-project#152394 is still open), restoring the LLVM 21 `__has_include` guard seemed the smallest thing that keeps the no-libc build going.

(Reply drafted with Claude Code, Claude Fable 5.1, and reviewed by me; the derivation comparisons were run by hand with `nix-instantiate`.)
