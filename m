From: "Geobert" <Geobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-remapper
Date: Sat, 11 Jul 2026 20:16:53 +0000
Message-ID: <540703.c4948616691@nixpkgs.nixlore.dev>
In-Reply-To: <540703@nixpkgs.nixlore.dev>
References: <540703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540703#issuecomment-4948616691
X-GitHub-Login: Geobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made these changes to the derivation file and it seems to build. I'm not sure what else could be missing though, maybe someone who knows more about the package and Python could take it to a PR
> 
> --- /tmp/.psub.K7r8oz   2026-07-11 17:06:45.119363054 +0200
> +++ packages/common/input-remapper.nix  2026-07-11 17:06:37.120412641 +0200
> @@ -32,14 +32,15 @@
>  in
>  (python3Packages.buildPythonApplication rec {
>    pname = "input-remapper";
> -  version = "2.2.0";
> -  format = "setuptools";
> +  version = "2.2.1";
> +  pyproject = true;
> +  # format = "setuptools";
> 
>    src = fetchFromGitHub {
>      owner = "sezanzeb";
>      repo = "input-remapper";
>      tag = version;
> -    hash = "sha256-MZO40Y8ym/lwHB8PETdtByAJb/UMMM6pRAAgAYao8UI=";
> +    hash = "sha256-CFg/AvmZseU1f9bWI4CtYp9blvAhCgGzVWE8csVDbyE=";
>    };
> 
>    postPatch = ''
> @@ -65,6 +66,7 @@
> 
>    dependencies = with python3Packages; [
>      setuptools # needs pkg_resources
> +    packaging
>      pygobject3
>      evdev
>      pkgconfig
> @@ -72,6 +74,7 @@
>      pydbus
>      gtksourceview4
>      psutil
> +    dasbus
>    ];

How can I test that on my system?
