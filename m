From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cockpit-zfs, fzf-zsh-plugin, jmc2obj, melos: add update script and update
Date: Sun, 19 Apr 2026 20:00:15 +0000
Message-ID: <499297.rc3107422359@nixpkgs.nixlore.dev>
In-Reply-To: <499297.patch.b5dfa4a06185@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev> <499297.patch.b5dfa4a06185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297#discussion_r3107422359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/update.sh b/pkgs/by-name/me/melos/update.sh
> @@ -0,0 +1,92 @@
> [...]
> +set -e
> +
> +# Get the directory where this script is located
> +script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
> +
> +# Fetch the latest tags from GitHub
> +echo "Fetching latest tags from GitHub..." >&2
> +tags=$(curl -s "https://api.github.com/repos/invertase/melos/tags?per_page=20")

```suggestion
tags=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "https://api.github.com/repos/invertase/melos/tags?per_page=20")
```
