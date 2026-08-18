From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Tue, 18 Aug 2026 02:29:18 +0000
Message-ID: <539430.rc3800481302@nixpkgs.nixlore.dev>
In-Reply-To: <539430.rc3800330515@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.rc3800330515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3800481302
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -214,7 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # Fixes https://github.com/NixOS/nixpkgs/issues/393603
>        (lib.cmakeBool "COMPILER_RT_DISABLE_AARCH64_FMV" true)
>    ++ lib.optionals withAtomics [
> -    (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" (!withAtomicsLib))
> +    (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" withAtomicsLib)

Believe it or not, yes. As written, the polarity was inverted. Upstream includes `atomic.c` in `builtins` only when `COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN` is false. Therefore, when `withAtomicsLib` is true, it must be excluded from `builtins`; when false, it must remain there.

LLVM's CMake logic confirms this directly: https://github.com/llvm/llvm-project/blob/release/21.x/compiler-rt/lib/builtins/CMakeLists.txt#L222-L250

Let me be perfectly honest, though- Sol happened to find this one; I simply verified it with a verbal "Damn." 😂 Seemed correct to include it. Because... this corrects it. LOL

CMake behaved correctly, anyway, which is why it didn't fail any tests despite being fed the inverted/incorrect value
