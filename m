From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.0.59 -> 2.0.61
Date: Mon, 08 Dec 2025 09:23:36 +0000
Message-ID: <468505.rc2597770958@nixpkgs.nixlore.dev>
In-Reply-To: <468505.rc2597629529@nixpkgs.nixlore.dev>
References: <468505@nixpkgs.nixlore.dev> <468505.rc2597629529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468505#discussion_r2597770958
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/update.sh b/pkgs/by-name/cl/claude-code/update.sh
> @@ -1,10 +1,15 @@
> [...]
>  AUTHORIZED=1 NIXPKGS_ALLOW_UNFREE=1 nix-update claude-code --version="$version" --generate-lockfile
> -nix-update vscode-extensions.anthropic.claude-code --use-update-script --version "$version"
> +
> +# nix-update can't update package-lock.json along with npmDepsHash
> +# TODO: Remove this workaround if nix-update can update package-lock.json along with npmDepsHash.
> +(nix-build --expr '((import ./.) { system = builtins.currentSystem; }).claude-code.npmDeps.overrideAttrs { outputHash = ""; outputHashAlgo = "sha256"; }' 2>&1 || true) \
> +| sed -nE '$s/ *got: *(sha256-[A-Za-z0-9+/=-]+).*/\1/p' \
> +| xargs -I{} sed -i 's|npmDepsHash = "sha256-[^"]*";|npmDepsHash = "{}";|' pkgs/by-name/cl/claude-code/package.nix

If I added it in update.sh, it will only generate one commit.
If we want to generate two commit, maybe split it into two is better.
