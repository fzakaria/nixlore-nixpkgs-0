From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Fri, 03 Oct 2025 17:59:54 +0000
Message-ID: <448244.rc2402849754@nixpkgs.nixlore.dev>
In-Reply-To: <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2402849754
X-GitHub-Login: marcin-serwin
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

They don't seem to be case-sensitive anymore. GOG version of Fallout 1 has them uppercased but they still work if I remove this check.
