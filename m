From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: add patch that fixes integration with hyprland
Date: Wed, 03 Dec 2025 12:00:02 +0000
Message-ID: <467280.rc2584837520@nixpkgs.nixlore.dev>
In-Reply-To: <467280.rc2583415076@nixpkgs.nixlore.dev>
References: <467280@nixpkgs.nixlore.dev> <467280.rc2583415076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467280#discussion_r2584837520
X-GitHub-Login: dasj19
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

sorry for the delay I got a bit confused about the hashes, the latest changes should reflect the correct hash and it works with includes as well.
