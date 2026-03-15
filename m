From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Sun, 15 Mar 2026 20:48:41 +0000
Message-ID: <475273.rc2937331292@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2937331292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/update.sh b/pkgs/by-name/fo/foldersync-desktop/update.sh
> @@ -0,0 +1,35 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash curl coreutils jq nix
> +
> +set -eu -o pipefail
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +latestVersion=$(curl -sSfL https://api.github.com/repos/tacitdynamics/foldersync-desktop-production/releases/latest | jq -r '.tag_name')

```suggestion
latestVersion=$(curl -sSfL ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/tacitdynamics/foldersync-desktop-production/releases/latest | jq -r '.tag_name')
```
