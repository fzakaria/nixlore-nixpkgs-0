From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elpa: fix CUDA build
Date: Mon, 28 Sep 2026 12:58:47 +0000
Message-ID: <567866.rc4122406629@nixpkgs.nixlore.dev>
In-Reply-To: <567866.patch.d4a3701004c5@nixpkgs.nixlore.dev>
References: <567866@nixpkgs.nixlore.dev> <567866.patch.d4a3701004c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567866#discussion_r4122406629
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elpa/package.nix b/pkgs/by-name/el/elpa/package.nix
> @@ -87,13 +94,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      }"
> -
>      export CFLAGS=$FCFLAGS
> +  ''
> +  # elpa's CUDA support pulls in a custom compiler wrapper
> +  # that does not distinguish gcc/g++
> +  + lib.optionalString enableCuda ''
> +    export LDFLAGS="-lstdc++"

Shouldnt this go into env.LDFLAGS?
