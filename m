From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Mon, 27 Jul 2026 08:24:52 +0000
Message-ID: <542871.rc3655506061@nixpkgs.nixlore.dev>
In-Reply-To: <542871.patch.21020ff8377e@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.patch.21020ff8377e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3655506061
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -71,18 +73,32 @@ stdenv.mkDerivation (
> [...]
> +
> +    postFixup = ''
> +      if test -e $out/nix-support/propagated-build-inputs; then
> +          ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
> +      fi
> +
> +      find $out -type f \( -name '*.so' -o -name '*.dylib' \) -exec \
> +        remove-references-to -t ${stdenv.cc} -t ${stdenv.cc.cc} {} +

Why are these libraries ending up referencing cc?
