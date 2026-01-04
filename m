From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Sun, 04 Jan 2026 02:11:01 +0000
Message-ID: <475512.rc2659266638@nixpkgs.nixlore.dev>
In-Reply-To: <475512.rc2655066507@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.rc2655066507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2659266638
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/update.sh b/pkgs/by-name/ie/ieda/update.sh
> @@ -0,0 +1,28 @@
> [...]
> +#!nix-shell -i bash -p curl jq nix-prefetch-scripts
> +
> +set -eu -o pipefail
> +
> +oldVersion="$(nix-instantiate --eval -E "with import ./. {}; lib.getVersion ieda" | tr -d '"')"
> +latestCommit="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/commits?sha=master | jq -r '.[0].sha')"
> +commitDate="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/commits/"$latestCommit" | jq -r '.commit.committer.date[:10]')"
> +newVersion="0.1.0-unstable-$commitDate"

This is no longer needed in the new version of `update.sh`.
