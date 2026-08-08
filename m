From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:33:20 +0000
Message-ID: <510274.rc3740179425@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740179425
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
> +}
> +
> +releaseInfo="$(curl_github \
> +  "https://api.github.com/repos/stashapp/stash/releases/latest")"
> +
> +releaseTag="$(jq -r ".tag_name" <<< $releaseInfo)"
> +releaseDate="$(jq -r ".created_at" <<< $releaseInfo)"

nit: quoting, for shellcheck's SC2086. Also, `published_at` is the field stash itself uses for the release date in `internal/api/check_version.go`, and it is 45 minutes later than `created_at` for this release.
```suggestion
releaseTag="$(jq -r '.tag_name' <<< "$releaseInfo")"
releaseDate="$(jq -r '.published_at' <<< "$releaseInfo")"
```
