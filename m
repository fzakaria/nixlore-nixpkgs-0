From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nexusmods-app: 0.14.3 -> 0.15.2
Date: Mon, 18 Aug 2025 13:19:31 +0000
Message-ID: <433654.rc2282375700@nixpkgs.nixlore.dev>
In-Reply-To: <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
References: <433654@nixpkgs.nixlore.dev> <433654.patch.ee180d457a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433654#discussion_r2282375700
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh b/pkgs/by-name/ne/nexusmods-app/game-hashes/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +
> +set -eu -o pipefail
> +
> +self=$(realpath "$0")
> +dir=$(dirname "$self")
> +cd "$dir"/../../../../../
> +
> +old_release=$(nix-instantiate --eval --raw --attr nexusmods-app.gameHashes.release)

It's common to use `$UPDATE_NIX_ATTR_PATH` for the attribute path.  Your call though
