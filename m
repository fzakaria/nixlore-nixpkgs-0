From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Sun, 05 Oct 2025 15:01:03 +0000
Message-ID: <444821.rc2404524252@nixpkgs.nixlore.dev>
In-Reply-To: <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev> <444821.patch.58d045414a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#discussion_r2404524252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/update.sh b/pkgs/by-name/du/duckstation/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +                | jq -r '.hash')
> +
> +echo "Using pinned shaderc..."
> +shaderc_rev=$(grep "SHADERC=" "$pinned_versions" | sed 's|.*=||g')
> +shaderc_hash=$(nix --extra-experimental-features "nix-command flakes" flake prefetch github:stenzek/shaderc/"$shaderc_rev" --json | jq -r '.hash')
> +
> +echo "Fetching latest chtdb commit..."
> +chtdb_json=$(curl -s "https://api.github.com/repos/duckstation/chtdb/commits?per_page=1")

same here
