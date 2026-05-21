From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: add updateScript
Date: Thu, 21 May 2026 20:18:26 +0000
Message-ID: <509753.rc3284072642@nixpkgs.nixlore.dev>
In-Reply-To: <509753.patch.cb0155c34e05@nixpkgs.nixlore.dev>
References: <509753@nixpkgs.nixlore.dev> <509753.patch.cb0155c34e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509753#discussion_r3284072642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/update.sh b/pkgs/by-name/ma/mas/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +#!nix-shell -i bash -p curl jq nurl gnused
> +
> +set -eu
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +NIX_DRV="$ROOT/package.nix"
> +
> +VERSION="$(curl -s https://api.github.com/repos/mas-cli/mas/releases/latest \

```suggestion
VERSION="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/mas-cli/mas/releases/latest \
```
