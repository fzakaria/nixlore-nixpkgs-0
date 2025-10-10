From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 12:49:59 +0000
Message-ID: <450538.rc2419982569@nixpkgs.nixlore.dev>
In-Reply-To: <450538.patch.a034f9a02c8a@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.patch.a034f9a02c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2419982569
X-GitHub-Login: matteo-pacini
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

@iedame We build dynamic libraries by default in Nixpkgs, so that should be the priority.

If you want to have a static version too, you can check against `stdenv.hostPlatform.isStatic` and build the `.a` archive instead.

The expectation is:

`nix build nixpkgs#fpattern` -> `.so` (required)
`nix build nixpkgs#pkgsStatic.fpatterm` -> `.a.` (optional, a lot of packages still do not work through `pkgsStatic`)

See:
- https://github.com/NixOS/nixpkgs/issues/69104#issuecomment-533213095
