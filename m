From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.starlette-compress: only use brotlicffi with PyPy
Date: Thu, 08 Jan 2026 21:52:07 +0000
Message-ID: <478067.rc2674026428@nixpkgs.nixlore.dev>
In-Reply-To: <478067.patch.5487d6059bc3@nixpkgs.nixlore.dev>
References: <478067@nixpkgs.nixlore.dev> <478067.patch.5487d6059bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478067#discussion_r2674026428
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
> @@ -27,8 +28,7 @@ buildPythonPackage rec {
>    build-system = [ hatchling ];
>  
>    dependencies = [
> -    brotli
> -    brotlicffi
> +    (if isPyPy then brotlicffi else brotli)
>      starlette
>      zstandard

Nothing to do with the change which is completely fine. But I also noticed zstandard is unnecessary for Python 3.14+. Idk if you want to include that too or don't want to. Nonetheless it's good to go.

https://github.com/Zaczero/starlette-compress/blob/e6baaeeadb2a54e0ec1cb7e4af89a2e0913ed438/pyproject.toml#L8
