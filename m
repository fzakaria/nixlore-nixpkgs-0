From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:36:52 +0000
Message-ID: <510274.rc3740184465@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740184465
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +releaseTag="$(jq -r ".tag_name" <<< $releaseInfo)"
> +releaseDate="$(jq -r ".created_at" <<< $releaseInfo)"
> +tagInfo="$(curl_github \
> +  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag")"
> +
> +appDate="$(date -d $releaseDate '+%Y-%m-%d %H:%M:%S')"
> +version="$(expr $releaseTag : 'v\(.*\)')"
> +gitHash="$(jq -r '.object.sha' <<< $tagInfo | cut -c-8)"

nit: quoting again. Also, `jq` can slice, which drops the pipeline and the `cut`. Assumes the `commits` endpoint from my comment above.
```suggestion
gitHash="$(jq -r '.sha[0:8]' <<< "$commitInfo")"
```
