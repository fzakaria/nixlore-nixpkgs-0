From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 03:52:14 +0000
Message-ID: <491086.rc2844342427@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2835483444@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2835483444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2844342427
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.sh b/pkgs/by-name/pa/pana/update.sh
> @@ -0,0 +1,61 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=./. -i bash -p coreutils jq yq-go git nix-prefetch-github common-updater-scripts dart
> +
> +#shellcheck shell=bash
> +
> +set -euo pipefail
> +
> +PACKAGE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

Changed it to a nix command as per @qzylinra feedback. Using `nix eval` instead of `nix edit` which he later revealed tho.
