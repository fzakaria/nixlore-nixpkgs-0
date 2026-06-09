From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Tue, 09 Jun 2026 09:23:04 +0000
Message-ID: <509573.rc3379447794@nixpkgs.nixlore.dev>
In-Reply-To: <509573.rc3374899035@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.rc3374899035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3379447794
X-GitHub-Login: sempiternal-aurora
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

Would `$out/share/hol` on it's own also work? Just purely because linking to `$out/share/hol/src/bin` seems weird to me. And I don't think there's anything else in `/$out/share/hol` anyways.
