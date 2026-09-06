From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 23:01:41 +0000
Message-ID: <560397.rc3945535810@nixpkgs.nixlore.dev>
In-Reply-To: <560397.rc3942844034@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.rc3942844034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3945535810
X-GitHub-Login: RatCornu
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

I kept it from #404187: I don't understand exactly how update scripts work so I cannot tell you exactly. Ping @nanoyaki, the original author of this part of the PR
