From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 13:50:30 +0000
Message-ID: <450538.rc2420321277@nixpkgs.nixlore.dev>
In-Reply-To: <450538.rc2419982569@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.rc2419982569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2420321277
X-GitHub-Login: toonn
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

Darwin will happily use dynamic libraries with a `.so` extension. It's just convention, so following upstream is probably the path of least confusion.
