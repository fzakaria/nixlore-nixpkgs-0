From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: add patch that fixes integration with hyprland
Date: Wed, 03 Dec 2025 02:27:42 +0000
Message-ID: <467280.rc2583415076@nixpkgs.nixlore.dev>
In-Reply-To: <467280.patch.c36c2cba5138@nixpkgs.nixlore.dev>
References: <467280@nixpkgs.nixlore.dev> <467280.patch.c36c2cba5138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467280#discussion_r2583415076
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -19,6 +20,16 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-rtAw6tdZY0BKb6Qjk/LHYYMB9nCPzkmw95wdjhJ191s=";
>    };
>  
> +  patches = [
> +    # Remove this patch from versions higher than 2.4.7-17.
> +    # Fixes integration with pyprland 0.52.0+.
> +    (fetchpatch {
> +      url = "https://github.com/hyprland-community/pyprland/compare/2.4.7...21c0479a52df41f15bb798e28f67daab8b1ad0e3.patch";

I think only https://github.com/hyprland-community/pyprland/commit/21c0479a52df41f15bb798e28f67daab8b1ad0e3 is relevant?
