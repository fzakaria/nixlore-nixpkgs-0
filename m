From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages.*: fix shebangs
Date: Thu, 01 Oct 2026 11:05:47 +0000
Message-ID: <564731.rc4154678273@nixpkgs.nixlore.dev>
In-Reply-To: <564731.rc4052669764@nixpkgs.nixlore.dev>
References: <564731@nixpkgs.nixlore.dev> <564731.rc4052669764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564731#discussion_r4154678273
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -128,7 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [ jq ];
>    buildInputs =
> -    lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders
> +    lib.optionals (!stdenv.hostPlatform.useLLVM) [
> +      python3 # FIXME: infinite recursion for pkgsLLVM

I think it would be good to eventually do it correctly (even at the cost of some complexity, as you said), but I don't think I'll have time to look into this any time soon, so I'll go ahead and merge this for now so we fix most of the issues at least.
