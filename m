From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 23:01:11 +0000
Message-ID: <523179.rc3408728420@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408653449@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408653449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408728420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -207,11 +222,14 @@ async def resolve_providers(manifests) -> tuple[Set, List]:
> [...]
>              # allow substituting requirement specifications that packaging cannot parse
> -            if requirement in PACKAGE_MAP:
> -                requirement = PACKAGE_MAP[requirement]
> +            matched_key = next(
> +                (k for k in PACKAGE_MAP if requirement.startswith(k)), None
> +            )
> +            if matched_key:
> +                requirement = PACKAGE_MAP[matched_key]

We should probably parse the strings instead with packaging or so, but that works for now and it is just the update script.
