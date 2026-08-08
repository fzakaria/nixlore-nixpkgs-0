From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:41:30 +0000
Message-ID: <510274.rc3740190732@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740190732
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +appDate="$(date -d $releaseDate '+%Y-%m-%d %H:%M:%S')"
> +version="$(expr $releaseTag : 'v\(.*\)')"
> +gitHash="$(jq -r '.object.sha' <<< $tagInfo | cut -c-8)"
> +
> +sed -E -i "s/(appDate = \").*\";/\1$appDate\";/" $SCRIPT_DIR/package.nix
> +sed -E -i "s/(gitHash = \").*\";/\1$gitHash\";/" $SCRIPT_DIR/package.nix
> +
> +nix-update stash --version "$version"

Without `--subpackage frontend` the frontend's pnpm hash is never updated, since nix-update reads `pnpmDeps.outputHash`, and that lives on `stash.frontend` rather than on `stash`. `UPDATE_NIX_ATTR_PATH` is what the automated updaters set.
```suggestion
nix-update "${UPDATE_NIX_ATTR_PATH:-stash}" --subpackage frontend --version "$version"
```
