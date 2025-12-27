From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 17:12:22 +0000
Message-ID: <474476.rc2649233758@nixpkgs.nixlore.dev>
In-Reply-To: <474476.rc2649206635@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev> <474476.rc2649206635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#discussion_r2649233758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -73,12 +74,25 @@ buildPythonPackage rec {
> [...]
> +    ++
> +      lib.optionals
> +        (pythonAtLeast "3.14" && stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
> +        [
> +          # don't assert RecursionError in monster dtype test
> +          # see https://github.com/numpy/numpy/pull/30375
> +          (fetchpatch2 {
> +            url = "https://github.com/numpy/numpy/commit/eeaf04662e07cc8e2041f3e25bbd3698949a0c02.patch?full_index=1";

So do I understand correctly that in general, from now on it is safer to use `fetchpatch2` with `?full_index=1`? I also noticed the patchutils version is higher for `fetchpatch2`...

https://github.com/NixOS/nixpkgs/blob/1245fad6f48490d7b69238ff809e95fe843fa043/pkgs/top-level/all-packages.nix#L537-L554
