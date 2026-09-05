From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Sat, 05 Sep 2026 20:31:55 +0000
Message-ID: <539430.rc3941970795@nixpkgs.nixlore.dev>
In-Reply-To: <539430.rc3800330515@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.rc3800330515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3941970795
X-GitHub-Login: eveeifyeve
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

Unfortunately this doesn't solve https://github.com/NixOS/nixpkgs/issues/506348 still getting the same issue.
