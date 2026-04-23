From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Thu, 23 Apr 2026 23:19:26 +0000
Message-ID: <510274.rc3134498727@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3134498727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +  "https://api.github.com/repos/stashapp/stash/releases/latest"`"
> +
> +releaseTag="`jq -r ".tag_name" <<< $releaseInfo`"
> +releaseDate="`jq -r ".created_at" <<< $releaseInfo`"
> +tagInfo="`curl_github \
> +  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag"`"
> +
> +appDate=`date -d $releaseDate '+%Y-%m-%d %H:%M:%S'`

```suggestion
releaseTag="$(jq -r ".tag_name" <<< $releaseInfo)"
releaseDate="$(jq -r ".created_at" <<< $releaseInfo)"
tagInfo="$(curl_github \
  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag")"

appDate="$(date -d $releaseDate '+%Y-%m-%d %H:%M:%S')"
```
