From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-app: init at 1.1.11
Date: Fri, 21 Aug 2026 20:27:39 +0000
Message-ID: <554431.rc3833471606@nixpkgs.nixlore.dev>
In-Reply-To: <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
References: <554431@nixpkgs.nixlore.dev> <554431.patch.b362b947e57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554431#discussion_r3833471606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-app/update.sh b/pkgs/by-name/gi/github-copilot-app/update.sh
> @@ -0,0 +1,36 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq perl nix
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +PACKAGE_NIX="$ROOT/package.nix"
> +
> +latest_tag=$(curl -s "https://api.github.com/repos/github/app/releases/latest" | jq -r .tag_name)

```suggestion
latest_tag=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/github/app/releases/latest" | jq -r .tag_name)
```
