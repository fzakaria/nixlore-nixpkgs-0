From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Fri, 26 Sep 2025 17:44:06 +0000
Message-ID: <445474.rc2383063361@nixpkgs.nixlore.dev>
In-Reply-To: <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev> <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#discussion_r2383063361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/update.sh b/pkgs/by-name/se/session-desktop/update.sh
> @@ -0,0 +1,29 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +
> +set -euo pipefail
> +
> +currentVersion="$(nix-instantiate --eval --raw -A session-desktop.version)"
> +latestVersion="$(curl -s https://api.github.com/repos/session-foundation/session-desktop/releases/latest | jq -r .tag_name | sed 's/^v//')"

This needs to optionally take a GITHUB_TOKEN, please see other parts of the code on how to do this.
