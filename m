From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 17:19:38 +0000
Message-ID: <474476.rc2649236784@nixpkgs.nixlore.dev>
In-Reply-To: <474476.rc2649206635@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev> <474476.rc2649206635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#discussion_r2649236784
X-GitHub-Login: Aleksanaa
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

No, theoretically we can continue to use `fetchpatch` without issues. `full_index` is only used for `fetchpatch2`. In each version of `patchutils`, some functions will be added and some functions fixed, but there may also be some breaking changes.

See https://github.com/NixOS/nixpkgs/issues/266556
