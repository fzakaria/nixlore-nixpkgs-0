From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 01:10:54 +0000
Message-ID: <523179.rc3408843679@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3291520886@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3291520886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408843679
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -202,11 +205,14 @@ async def resolve_providers(manifests) -> Set:
> [...]
>              # allow substituting requirement specifications that packaging cannot parse
> -            if requirement in PACKAGE_MAP:
> -                requirement = PACKAGE_MAP[requirement]
> +            matched_key = next(
> +                (k for k in PACKAGE_MAP if requirement.startswith(k)), None
> +            )
> +            if matched_key:
> +                requirement = PACKAGE_MAP[matched_key]

That is the correct name. Our package name is wrong.

https://github.com/Mic92/python-mpd2/blob/main/pyproject.toml#L6
