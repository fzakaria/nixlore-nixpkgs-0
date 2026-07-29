From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: strip dynamic libraries
Date: Wed, 29 Jul 2026 00:16:08 +0000
Message-ID: <542871.rc3670066418@nixpkgs.nixlore.dev>
In-Reply-To: <542871.rc3655506061@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev> <542871.rc3655506061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871#discussion_r3670066418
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

I looked into it and think it's because the libraries are not being stripped during the fixup phase. Instead of this, try adding `stripDebugList = [ "library/${attrs.pname}/libs" ];`.
