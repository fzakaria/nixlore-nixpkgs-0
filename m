From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Wed, 10 Dec 2025 23:31:51 +0000
Message-ID: <467649.rc2608566269@nixpkgs.nixlore.dev>
In-Reply-To: <467649.patch.418eb8a88d8f@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev> <467649.patch.418eb8a88d8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#discussion_r2608566269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
> @@ -0,0 +1,32 @@
> [...]
> +
> +OWNNER="duplicati"
> +REPO="duplicati"
> +
> +SCRIPT_DIR=$(dirname "$(readlink -f "$0")")
> +TARGET="$SCRIPT_DIR/package.nix"
> +
> +TAG=$(curl -s "https://api.github.com/repos/$OWNNER/$REPO/tags" |

```suggestion
TAG=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/$OWNNER/$REPO/tags" |
```
