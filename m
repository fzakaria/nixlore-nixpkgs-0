From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 15:00:44 +0000
Message-ID: <444821.rc2404524152@nixpkgs.nixlore.dev>
In-Reply-To: <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev> <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#discussion_r2404524152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/update.sh b/pkgs/by-name/du/duckstation/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +# shellcheck shell=bash
> +
> +set -euo pipefail
> +location="$(dirname "${BASH_SOURCE[0]}")"
> +
> +echo "checking for new tagged release (github:stenzek/duckstation)..."
> +old_version=$(nix --extra-experimental-features nix-command eval --raw -f . duckstation.src.tag)
> +new_version=$(curl -s "https://api.github.com/repos/stenzek/duckstation/tags?per_page=1" | jq -r '.[0].name')

This must optionally take a GITHUB_TOKEN to avoid rate limits.
