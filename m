From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Wed, 15 Jul 2026 21:55:36 +0000
Message-ID: <541251.rc3590997595@nixpkgs.nixlore.dev>
In-Reply-To: <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev> <541251.patch.f6fbf3ab598d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#discussion_r3590997595
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/papermc/update.py b/pkgs/games/papermc/update.py
> @@ -76,26 +84,46 @@ def fetch_latest_version_builds(self):
> [...]
>  
> +        print("Fetching version hashes")
>          for version in self.versions:
> -            url = f"{self.base_url}/versions/{version.name}/builds/{version.build_number}/downloads/paper-{version.full_name}.jar"
> -            version.hash = self.download_and_generate_sha256_hash(url)
> +            version.build_number
> +            url = f"{self.base_url}/versions/{version.name}/builds/{version.build_number}"
> +            response = requests.get(url, HEADER)

```suggestion
            response = requests.get(url, headers=HEADER)
```
Same as above
