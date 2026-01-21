From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: remove pcre from build input
Date: Wed, 21 Jan 2026 12:17:03 +0000
Message-ID: <482232.rc2712317037@nixpkgs.nixlore.dev>
In-Reply-To: <482232.patch.187048f60df0@nixpkgs.nixlore.dev>
References: <482232@nixpkgs.nixlore.dev> <482232.patch.187048f60df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482232#discussion_r2712317037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
> @@ -171,13 +171,13 @@ stdenv.mkDerivation rec {
> [...]
> +      #!nix-shell -i bash -p curl common-updater-scripts
>  
>        set -eu -o pipefail
>  
>        # Expect the text in format of 'Current Version 3.0.1 (19th October 2023)'
>        new_version="$(curl -s https://www.argyllcms.com/ |
> -          pcregrep -o1 '>Current Version ([0-9.]+) ')"
> +          sed -n 's/.*>Current Version \\([0-9.][0-9.]*\\) .*/\\1/p')"

This is not returning the same thing as pcregrep.
