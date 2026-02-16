From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: refactor to use prebuilt binaries
Date: Mon, 16 Feb 2026 12:40:49 +0000
Message-ID: <490963.rc2812248439@nixpkgs.nixlore.dev>
In-Reply-To: <490963.patch.4d9505260318@nixpkgs.nixlore.dev>
References: <490963@nixpkgs.nixlore.dev> <490963.patch.4d9505260318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490963#discussion_r2812248439
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-copilot-cli/update.sh b/pkgs/by-name/gi/github-copilot-cli/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +#!nix-shell -i bash -p curl jq nix
> +
> +set -euo pipefail
> +
> +ROOT="$(dirname "$(readlink -f "$0")")"
> +SOURCES_FILE="$ROOT/sources.json"
> +
> +LATEST_TAG=$(curl -s https://api.github.com/repos/github/copilot-cli/releases/latest | jq -r .tag_name)

Consider validating the API response to prevent the script from proceeding with invalid data if GitHub API is unreachable:

```bash
if [ -z "$LATEST_TAG" ] || [ "$LATEST_TAG" = "null" ]; then
  echo "Failed to fetch latest release from GitHub API"
  exit 1
fi
```
