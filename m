From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.updater: refactor `Ide` & `VersionInfo` methods
Date: Mon, 12 Oct 2026 06:25:40 +0000
Message-ID: <573006.rc4245189024@nixpkgs.nixlore.dev>
In-Reply-To: <573006.patch.ec3c7d114664@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev> <573006.patch.ec3c7d114664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006#discussion_r4245189024
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/fetcher.py
> @@ -9,29 +10,40 @@
> [...]
> -        download_response.raise_for_status()
> -        return download_response.content.decode("UTF-8").split(" ")[0]
> +    @cached_property
> +    def hashed_urls(self) -> dict[str, HashedUrl | None]:
> +        return {
> +            system: (HashedUrl(url) if url else None)
> +            for system, url in self.urls.items()
> +        }

wouldn't it be simpler to directly store the values as `HashedUrl`? As far as I can see, there's only one point in the code that generates `VersionInfo` and it's only used hashed.
