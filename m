From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:34:29 +0000
Message-ID: <510274.rc3740181270@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740181270
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +  "https://api.github.com/repos/stashapp/stash/releases/latest")"
> +
> +releaseTag="$(jq -r ".tag_name" <<< $releaseInfo)"
> +releaseDate="$(jq -r ".created_at" <<< $releaseInfo)"
> +tagInfo="$(curl_github \
> +  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag")"
> +
> +appDate="$(date -d $releaseDate '+%Y-%m-%d %H:%M:%S')"

This is non-reproducible because it renders in local time. `appDate` in `package.nix` is 03:03:09, which is CEST rather than the UTC the API returns, so the value depends on the timezone of whoever runs the update.
```suggestion
appDate="$(date -u -d "$releaseDate" '+%Y-%m-%d %H:%M:%S')"
```
