From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Mon, 08 Jun 2026 16:44:42 +0000
Message-ID: <509573.rc3374899035@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3374899035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -50,30 +52,28 @@ stdenv.mkDerivation {
> [...]
>  
> -    for f in tools/buildutils.sml help/src-sml/DOT;
> -    do
> -      substituteInPlace $f --replace "\"/usr/bin/dot\"" "\"${graphviz}/bin/dot\""
> -    done
> -
> -    #sed -i -e "/compute/,999 d" tools/build-sequence # for testing
> +    cp -a . "$out/src"

Lets not put files at $out/src and rather use $out/share/hol/src
