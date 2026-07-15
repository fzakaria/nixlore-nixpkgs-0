From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 22:07:22 +0000
Message-ID: <541251.rc3591070029@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3591070029
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -36,7 +39,8 @@ def fetch_versions(self, not_before_minor_version: int = 18):
>          Fetch all versions after given minor release
>          """
>  
> -        response = requests.get(self.base_url)
> +        url = f"{self.base_url}/versions"
> +        response = requests.get(url, HEADER)

```suggestion
        response = requests.get(url, headers=HEADER)
```
First positional parameter is `params`, so we need to specify `headers`
