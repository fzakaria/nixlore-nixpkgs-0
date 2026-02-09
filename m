From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Mon, 09 Feb 2026 15:38:33 +0000
Message-ID: <488265.rc2783325512@nixpkgs.nixlore.dev>
In-Reply-To: <488265.patch.f6f258efa101@nixpkgs.nixlore.dev>
References: <488265@nixpkgs.nixlore.dev> <488265.patch.f6f258efa101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488265#discussion_r2783325512
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -190,6 +207,11 @@ stdenv.mkDerivation (finalAttrs: {
>      lib.optional (stdenv.hostPlatform.isAarch64 && !haveLibc)
>        # Fixes https://github.com/NixOS/nixpkgs/issues/393603
>        (lib.cmakeBool "COMPILER_RT_DISABLE_AARCH64_FMV" true)
> +  ++ lib.optionals withAtomics [
> +    (lib.cmakeBool "COMPILER_RT_EXCLUDE_ATOMIC_BUILTIN" (!withAtomicsLib))
> +    (lib.cmakeBool "COMPILER_RT_BUILD_STANDALONE_LIBATOMIC" withAtomicsLib)
> +    (lib.cmakeBool "COMPILER_RT_LIBATOMIC_USE_PTHREAD" withAtomicsPthread)

IIRC this cmake option is only available in v19+ so I'm a bit worried about older versions failing to build, could you verify?
