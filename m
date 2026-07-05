From: "DOCtorActoAntohich" <DOCtorActoAntohich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: `aarch64-darwin` support
Date: Sun, 05 Jul 2026 19:25:42 +0000
Message-ID: <509690.rc3525500160@nixpkgs.nixlore.dev>
In-Reply-To: <509690.rc3076058372@nixpkgs.nixlore.dev>
References: <509690@nixpkgs.nixlore.dev> <509690.rc3076058372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509690#discussion_r3525500160
X-GitHub-Login: DOCtorActoAntohich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/puddletag/package.nix b/pkgs/by-name/pu/puddletag/package.nix
> @@ -33,10 +33,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
> -  ];
> +  buildInputs =
> +    with qt;
> +    [
> +      qtbase
> +    ]
> +    ++ lib.optionals stdenv.isLinux [
> +      qtwayland

since puddletag is still on qt5, i added a note about qt6 and wayland

squashed all the commits in one though, see [51f0e5b](https://github.com/NixOS/nixpkgs/pull/509690/commits/51f0e5b86cc27114c8b29a3ac03b07a1b2cfc27e)
