From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Sun, 15 Mar 2026 19:31:20 +0000
Message-ID: <500184.rc2937238325@nixpkgs.nixlore.dev>
In-Reply-To: <500184.patch.318f1c48f0d9@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev> <500184.patch.318f1c48f0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#discussion_r2937238325
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/river/update.sh b/pkgs/by-name/ri/river/update.sh
> @@ -0,0 +1,12 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash common-updater-scripts gnused zon2nix
> +
> +latest_tag=$(list-git-tags --url=https://codeberg.org/river/river-classic | sed 's/^v//' | sort --version-sort | tail --lines=1)
> +
> +update-source-version river-classic "$latest_tag"
> +
> +wget "https://codeberg.org/river/river-classic/raw/tag/v${latest_tag}/build.zig.zon"

```suggestion
wget "https://codeberg.org/river/river/raw/tag/v${latest_tag}/build.zig.zon"
```
