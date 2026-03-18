From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Wed, 18 Mar 2026 14:19:26 +0000
Message-ID: <427080.rc2953778099@nixpkgs.nixlore.dev>
In-Reply-To: <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev> <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#discussion_r2953778099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musicfree-desktop/update.sh b/pkgs/by-name/mu/musicfree-desktop/update.sh
> @@ -0,0 +1,34 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nodejs nix-update jq curl patch diffutils
> +
> +set -euo pipefail
> +
> +old_version=$(nix-instantiate --eval -A musicfree-desktop.version | tr -d '"')
> +new_version=$(curl -sL https://api.github.com/repos/maotoumao/MusicFreeDesktop/releases/latest | jq -r .tag_name | tr -d v)

```suggestion
new_version=$(curl -sL ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/maotoumao/MusicFreeDesktop/releases/latest | jq -r .tag_name | tr -d v)
```
