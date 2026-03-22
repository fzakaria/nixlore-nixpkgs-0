From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:20:39 +0000
Message-ID: <495854.rc2971875614@nixpkgs.nixlore.dev>
In-Reply-To: <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev> <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#discussion_r2971875614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
> @@ -0,0 +1,74 @@
> [...]
> +set -euo pipefail
> +
> +package="openrct2"
> +package_file="$(dirname "$0")/package.nix"
> +
> +current_version="$(nix eval --raw -f . $package.version)"
> +latest_tag="https://api.github.com/repos/OpenRCT2/OpenRCT2/releases/latest"
> +latest_version=$(curl -fsSL "$latest_tag" | jq -r '.tag_name | ltrimstr("v")')

```suggestion
latest_version=$(curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/OpenRCT2/OpenRCT2/releases/latest" | jq -r '.tag_name | ltrimstr("v")')
```
