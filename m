From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Fri, 03 Oct 2025 23:46:49 +0000
Message-ID: <448244.rc2403584186@nixpkgs.nixlore.dev>
In-Reply-To: <448244.rc2402849754@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.rc2402849754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2403584186
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    [ -d "$assetDir" ] || mkdir -p "$assetDir"
> +    cd "$assetDir"
> +
> +    notice=0 fault=0
> +    requiredFiles=(master.dat critter.dat)
> +    for f in "''${requiredFiles[@]}"; do
> +      if [ ! -f "$f" ]; then
> +        echo "Required file $f not found in $PWD, note the files are case-sensitive"

I added a check for uppercase in Fallout 1 since that seems to be the default for Steam and GOG versions nowadays. Same for the music folder. 
Fallout 2 doesn't have that problem, but the music folder is in `sound/music` in the Steam version so I added that to the file check, mine was erroring because the location is different but music is working as it should.
