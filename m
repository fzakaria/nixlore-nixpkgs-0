From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplex-chat-desktop: fix updates for aarch64-linux
Date: Fri, 08 May 2026 14:09:41 +0000
Message-ID: <518068.rc3209207602@nixpkgs.nixlore.dev>
In-Reply-To: <518068.patch.ec5d28b85b04@nixpkgs.nixlore.dev>
References: <518068@nixpkgs.nixlore.dev> <518068.patch.ec5d28b85b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518068#discussion_r3209207602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplex-chat-desktop/update.sh b/pkgs/by-name/si/simplex-chat-desktop/update.sh
> @@ -0,0 +1,32 @@
> [...]
> +#!nix-shell -i bash -p curl jq common-updater-scripts
> +
> +set -euo pipefail
> +
> +attr="simplex-chat-desktop"
> +
> +# Get the latest non-prerelease tag from GitHub.
> +latest=$(curl -fsSL \

```suggestion
latest=$(curl -fsSL ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} \
```
