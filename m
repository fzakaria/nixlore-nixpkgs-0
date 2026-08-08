From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 07:18:34 +0000
Message-ID: <510274.rc3740240686@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740240686
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +
> +releaseInfo="$(curl_github \
> +  "https://api.github.com/repos/stashapp/stash/releases/latest")"
> +
> +releaseTag="$(jq -r ".tag_name" <<< $releaseInfo)"
> +releaseDate="$(jq -r ".created_at" <<< $releaseInfo)"
> +tagInfo="$(curl_github \
> +  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag")"

nit: fits on one line. Also, `.object.sha` is only the commit because stash uses lightweight tags, so `commits` is the safer endpoint. This needs applying together with my comment on line 22.
```suggestion
commitInfo="$(curl_github "https://api.github.com/repos/stashapp/stash/commits/$releaseTag")"
```
