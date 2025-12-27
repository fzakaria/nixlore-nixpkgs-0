From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 16:59:56 +0000
Message-ID: <474476.rc2649228466@nixpkgs.nixlore.dev>
In-Reply-To: <474476.rc2649206752@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev> <474476.rc2649206752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#discussion_r2649228466
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -73,12 +74,25 @@ buildPythonPackage rec {
> [...]
> +    ]
> +    ++
> +      lib.optionals
> +        (pythonAtLeast "3.14" && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> +        [
> +          # don't assert RecursionError in monster dtype test
> +          # see https://github.com/numpy/numpy/pull/30375
> +          (fetchpatch2 {

> Why use `fetchpatch2` and not `fetchpatch`?

I would be neutral towards the choice, since the use of `fetchpatch2` is correct here.
