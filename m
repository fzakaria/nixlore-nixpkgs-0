From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Mon, 07 Sep 2026 01:00:51 +0000
Message-ID: <560397.rc3945863510@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc3942844034@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc3942844034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945863510
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suwayomi-webui/update-rev.sh b/pkgs/by-name/su/suwayomi-webui/update-rev.sh
> @@ -0,0 +1,15 @@
> [...]
> +
> +COMMIT_SHA="$(curl -s "$API_BASE/git/$REV" | jq -r .object.sha)"
> +REVISION="$(
> +  curl -I -s "$API_BASE"'/commits?per_page=1&sha='"$COMMIT_SHA" \
> +    | sed -n 's/.*"next".*page=\([0-9]*\).*"last".*/\1/p'
> +)"
> +
> +sed -i 's/revision = "[0-9]\+"/revision = "'"$REVISION"'"/' "$(dirname "$(readlink -f "$0")")/package.nix"

I remember doing this because of the issue mentioned in https://github.com/NixOS/nixpkgs/pull/560397/changes#r3945529329
I think the revision was required for the checksum but i don't remember anymore. Since that issue is resolved by disregarding the checksum, removing this entire script is probably for the better.
