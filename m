From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Thu, 09 Oct 2025 04:45:19 +0000
Message-ID: <448244.rc2415556255@nixpkgs.nixlore.dev>
In-Reply-To: <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2415556255
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    assetDir="''${XDG_DATA_HOME:-$HOME/.local/share}/fallout-ce"
> +    [ -d "$assetDir" ] || mkdir -p "$assetDir"
> +    cd "$assetDir"
> +
> +    notice=0 fault=0
> +    requiredFiles=(master.dat critter.dat)
> +    for f in "''${requiredFiles[@]}"; do
> +      if [ ! -f "$f" ] && [ ! -f "$(tr '[:lower:]' '[:upper:]' <<< "$f")" ]; then

if my memory serves it's the game that has the case sensitivity, normalizing the check won't solve that.

That might have changed though, I suggest experimenting.
