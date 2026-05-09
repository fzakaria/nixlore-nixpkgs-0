From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: enable tlsdesc on i686, x86_64 linux
Date: Sat, 09 May 2026 23:05:33 +0000
Message-ID: <518519.rc3214017942@nixpkgs.nixlore.dev>
In-Reply-To: <518519.patch.c87a95cbd3a3@nixpkgs.nixlore.dev>
References: <518519@nixpkgs.nixlore.dev> <518519.patch.c87a95cbd3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518519#discussion_r3214017942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -351,7 +351,18 @@ let
> [...]
> +    # In clang the support for -mtls-dialect has been added in 19.1.0, x86's gnu2 added in the same version:
> +    #   https://github.com/llvm/llvm-project/commit/36b4a9ccd9f7e04010476e6b2a311f2052a4ac20
> +    # This could be enabled in default in GCC via --with-tls since https://gcc.gnu.org/cgit/gcc/commit/?id=96a291c4bb0b8a00b0a125e6a60f60072ffe53a7 (GCC 16). No equivalent build-time option for LLVM yet.
> +    ++ optional (
> +      (targetPlatform ? gcc.tls-dialect)
> +      && (isClang -> versionAtLeast ccVersion "19.1")
> +      && (targetPlatform.isRiscV && isGNU -> versionAtLeast ccVersion "15.1")
> +    ) "-mtls-dialect=${targetPlatform.gcc.tls-dialect}";

I wonder if it makes sense to just hardcode the platform logic here if we’re hoping that we can make it a compiler default in future. If we could fully abstract it away it would be one thing, but `targetPlatform.isRiscV && isGNU` isn’t fun.
