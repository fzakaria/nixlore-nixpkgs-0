From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Sun, 15 Feb 2026 21:20:03 +0000
Message-ID: <489139.rc2809974208@nixpkgs.nixlore.dev>
In-Reply-To: <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2809974208
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -191,11 +220,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      + ''
>        substituteInPlace $out/lib/ghc/lib/settings \
> -        --replace-fail powerpc64-linux-gnu-gcc gcc \
> -        --replace-fail powerpc64-linux-gnu-g++ g++ \
> -        --replace-fail powerpc64-linux-gnu-ld ld \
> -        --replace-fail powerpc64-linux-gnu-ar ar \
> -        --replace-fail powerpc64-linux-gnu-ranlib ranlib \
> +        --replace-fail ${stdenv.hostPlatform.system}-gnu-gcc gcc \

better tie this to the selected attribute name.
