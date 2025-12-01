From: "LowYieldFire" <LowYieldFire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unison-ucm: add automatic update script for r-ryantm
Date: Mon, 01 Dec 2025 13:29:20 +0000
Message-ID: <466566.rc2577084006@nixpkgs.nixlore.dev>
In-Reply-To: <466566.rc2577044764@nixpkgs.nixlore.dev>
References: <466566@nixpkgs.nixlore.dev> <466566.rc2577044764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466566#discussion_r2577084006
X-GitHub-Login: LowYieldFire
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

Oh, thats a good question. It seems that anything tagged as pre-release is excluded from showing up in `releases/latest`. https://github.com/cli/cli/discussions/5131
https://docs.github.com/en/repositories/releasing-projects-on-github/managing-releases-in-a-repository
