From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Thu, 09 Oct 2025 08:41:52 +0000
Message-ID: <448244.rc2416011850@nixpkgs.nixlore.dev>
In-Reply-To: <448244.rc2415556255@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.rc2415556255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2416011850
X-GitHub-Login: iedame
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

I did a lot of testing and it worked without any problems in linux and darwin. Older versions of the game might have problems, but latest (the only one I had) worked fine.
