From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Sat, 11 Jul 2026 20:16:37 +0000
Message-ID: <540070.rc3564960883@nixpkgs.nixlore.dev>
In-Reply-To: <540070.rc3562475050@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev> <540070.rc3562475050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#discussion_r3564960883
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazarr/package.nix b/pkgs/by-name/ba/bazarr/package.nix
> @@ -1,75 +1,110 @@
> [...]
> +    ps.pillow
> +    ps.psycopg2
> +    ps.setuptools
> +    ps.webrtcvad
> +  ]);
>  in
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

Unfortunately, bazarr isn't really a proper python package as far as I can tell; it's just a bundle of `.py` files with a `bazarr.py` entry-point and self-vendored deps in `libs/`. In particular, there's no `setup.py` nor `pyproject.toml`, which breaks virtually all of the functionality of `buildPythonApplication`. I think we could make it work with `format = "other"`, but I'm not sure what that would buy us.
