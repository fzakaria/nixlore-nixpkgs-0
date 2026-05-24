From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 2.20.6 -> 2.22.5
Date: Sun, 24 May 2026 17:07:15 +0000
Message-ID: <523609.rc3295014312@nixpkgs.nixlore.dev>
In-Reply-To: <523609.patch.1c03a3fb2318@nixpkgs.nixlore.dev>
References: <523609@nixpkgs.nixlore.dev> <523609.patch.1c03a3fb2318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523609#discussion_r3295014312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/update.sh b/pkgs/by-name/n8/n8n/update.sh
> @@ -2,9 +2,6 @@
> [...]
>  set -euo pipefail
>  
> -new_version="$(curl -s 'https://api.github.com/repos/n8n-io/n8n/releases?per_page=30' | \
> -  jq -r '
> -    map(select(.prerelease | not) | .tag_name | select(startswith("n8n@")) | sub("^n8n@"; ""))
> -    | sort_by(split(".") | map(tonumber)) | last
> -    ')"
> +new_version="$(curl -s 'https://api.github.com/repos/n8n-io/n8n/releases/latest' |

```suggestion
new_version="$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} 'https://api.github.com/repos/n8n-io/n8n/releases/latest' |
```
