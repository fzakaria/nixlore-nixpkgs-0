From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 16:23:08 +0000
Message-ID: <450538.rc2421110931@nixpkgs.nixlore.dev>
In-Reply-To: <450538.rc2419982569@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.rc2419982569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2421110931
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix
> @@ -8,25 +8,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-/QvMQCmoocaXfDm3/c3IAPyfZqR6d7IiJ9UoFKZTpVI=";
>    };
>  
> +  buildPhase = ''
> +    runHook preBuild
> +    $CC $CFLAGS -c *.c
> +    $AR rcs libfpattern.a *.o

I really wish nix/nixpkgs had better documentation......
I am working on this, I was able to build using .so libraries but the games didn't launch correctly with the libraries. Unfortunately I can't find good examples or documentation to help.
