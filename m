From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Mon, 05 Jan 2026 02:25:04 +0000
Message-ID: <475512.rc2660131308@nixpkgs.nixlore.dev>
In-Reply-To: <475512.rc2659931420@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.rc2659931420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2660131308
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/update.sh b/pkgs/by-name/ie/ieda/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +commitDate="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/commits/"$latestCommit" | jq -r '.commit.committer.date[:10]')"
> +latestReleaseTag="$(curl -s https://gitee.com/api/v5/repos/oscc-project/iEDA/releases/latest | jq -r '.tag_name | ltrimstr("v")')"
> +
> +[ -z "$latestCommit" ] && { echo "Failed to fetch latest commit"; exit 1; }
> +[ -z "$commitDate" ] && { echo "Failed to fetch commit date"; exit 1; }
> +[ -z "$latestReleaseTag" ] && { echo "Failed to fetch release tag"; exit 1; }
> +
> +newVersion="$latestReleaseTag-unstable-$commitDate"

Due to the limitations of the upstream development schedule, this project currently doesn't have a tag :(
