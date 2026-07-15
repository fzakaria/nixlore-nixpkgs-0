From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 21:53:10 +0000
Message-ID: <541251.rc3590985540@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3590985540
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -76,26 +84,46 @@ def fetch_latest_version_builds(self):
> [...]
>                  return
>  
> -            # the highest build in response.json()['builds']:
> -            latest_build = response.json()['builds'][-1]
> +            # the latest build in from the api
> +            latest_build = response.json()['id']
>              version.build_number = latest_build
> +            # Download url from the api

```suggestion
            # Grab the url from the api
```
