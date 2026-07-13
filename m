From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Mon, 13 Jul 2026 09:47:24 +0000
Message-ID: <541251.rc3569608292@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3569608292
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -45,28 +49,32 @@ def fetch_versions(self, not_before_minor_version: int = 18):
>              print(e)
>              return
>  
> -        # we only want versions that are no pre-releases
> -        release_versions = filter(
> -            lambda v_name: all(s not in v_name for s in ["pre", "rc"]), response.json()["versions"])
> +
> +        release_versions = response.json()["versions"]

```suggestion
        release_versions = response.json()["versions"][::-1]
```
Reverse the versions so the `versions.json` doesn't get flipped upside down, causing a large diff.
