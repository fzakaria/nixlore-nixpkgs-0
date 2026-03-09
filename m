From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: 0.10.1 -> 0.10.2, update media_kit_hash
Date: Mon, 09 Mar 2026 22:43:18 +0000
Message-ID: <496184.rc2908316118@nixpkgs.nixlore.dev>
In-Reply-To: <496184.patch.d5e6f86c1266@nixpkgs.nixlore.dev>
References: <496184@nixpkgs.nixlore.dev> <496184.patch.d5e6f86c1266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496184#discussion_r2908316118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/update.sh b/pkgs/by-name/fl/fladder/update.sh
> @@ -1,10 +1,10 @@
> [...]
> -#!nix-shell -i bash -p yq nix bash coreutils nix-update common-updater-scripts ripgrep flutter
> +#!nix-shell -i bash -p curl jq yq-go nix bash nix-update common-updater-scripts ripgrep
>  
>  set -eou pipefail
>  
> -PACKAGE_DIR="$(realpath "$(dirname "$0")")"
> -cd "$PACKAGE_DIR"/..
> +PACKAGE_DIR=$(realpath "$(dirname "$0")")

```suggestion
PACKAGE_DIR="$(realpath "$(dirname "$0")")"
```
If someone clones the repo in a directory with space, this might break.
