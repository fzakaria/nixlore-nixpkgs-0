From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Fri, 22 May 2026 22:47:05 +0000
Message-ID: <523179.rc3291520886@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3291520886
X-GitHub-Login: SuperSandro2000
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

This is required to get the PACKAGE_MAP entry for python-mpd2 to work. The requirement contains the version constraint (eg `python-mpd2>=3.1.1`) and I did not find a better solution on the fast other than just checking if the prefix matches. It works good enough but could cause issues in the future.
