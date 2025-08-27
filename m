From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node: fix update script
Date: Wed, 27 Aug 2025 20:56:40 +0000
Message-ID: <437654.rc2305280482@nixpkgs.nixlore.dev>
In-Reply-To: <437654.patch.75fe7dbb27b9@nixpkgs.nixlore.dev>
References: <437654@nixpkgs.nixlore.dev> <437654.patch.75fe7dbb27b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437654#discussion_r2305280482
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/update.sh b/pkgs/by-name/ra/radicle-node/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p coreutils gnused common-updater-scripts nix-update
> +#!nix-shell -i bash -p coreutils gnugrep gnused common-updater-scripts nix-update
>  
> -version=$(list-git-tags | tail -1 | sed 's|^releases/||')
> +version=$(list-git-tags | grep -E '^releases/[0-9]+\.[0-9]+\.[0-9]+$' | sed 's|^releases/||' | sort -rV | head -1)

Also, I am not sure how strongly we can rely on the fact that all future versions will be of the form "X.Y.Z" with exactly three components. But it seems fine to not use a more convoluted regex until it actually turns out to be necessary.
