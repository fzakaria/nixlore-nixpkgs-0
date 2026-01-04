From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: add update script for r-ryantm
Date: Sun, 04 Jan 2026 08:12:05 +0000
Message-ID: <475512.rc2659490971@nixpkgs.nixlore.dev>
In-Reply-To: <475512.patch.1d250dd18c7a@nixpkgs.nixlore.dev>
References: <475512@nixpkgs.nixlore.dev> <475512.patch.1d250dd18c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475512#discussion_r2659490971
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/update.sh b/pkgs/by-name/ie/ieda/update.sh
> @@ -0,0 +1,26 @@
> [...]
> +
> +[ -z "$latestCommit" ] && { echo "Failed to fetch latest commit"; exit 1; }
> +[ -z "$commitDate" ] && { echo "Failed to fetch commit date"; exit 1; }
> +[ -z "$latestReleaseTag" ] && { echo "Failed to fetch release tag"; exit 1; }
> +
> +newVersion="$latestReleaseTag-unstable-$commitDate"
> +
> +if [ ! "$oldVersion" = "$newVersion" ]; then

I don't think this check is needed? 🤔 Seems like`update-source-version` [does the same thing](https://github.com/NixOS/nixpkgs/blob/2fd271ae7a341a2b2f3728f9d22f6890822f4888/pkgs/common-updater/scripts/update-source-version#L217)
