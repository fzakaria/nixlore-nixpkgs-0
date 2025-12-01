From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unison-ucm: add automatic update script for r-ryantm
Date: Mon, 01 Dec 2025 13:17:55 +0000
Message-ID: <466566.rc2577044764@nixpkgs.nixlore.dev>
In-Reply-To: <466566@nixpkgs.nixlore.dev>
References: <466566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466566#discussion_r2577044764
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison-ucm/update.sh b/pkgs/by-name/un/unison-ucm/update.sh
> @@ -0,0 +1,49 @@
> [...]
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +owner="unisonweb"
> +repo="unison"
> +pname="unison-ucm"
> +
> +# Fetch latest version
> +latest_tag=$(curl -s "https://api.github.com/repos/$owner/$repo/releases/latest" | jq -r .tag_name)

This currently returns the correct result, but when a pre-release happens will it get picked up as the latest?
