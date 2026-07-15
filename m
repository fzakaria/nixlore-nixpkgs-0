From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 21:44:57 +0000
Message-ID: <541251.rc3590943641@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3590943641
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -45,28 +49,32 @@ def fetch_versions(self, not_before_minor_version: int = 18):
> [...]
> +
> +        release_versions = response.json()["versions"][::-1]
>  
>          for version_name in release_versions:
> +            version_id = version_name["version"]["id"]
> +
> +        # we only want versions that are no pre-releases
> +            if ("pre" in version_id) or ("rc" in version_id):

```suggestion
            # we only want versions that are not pre-releases
            if ("pre" in version_id) or ("rc" in version_id):
```
Indentation
