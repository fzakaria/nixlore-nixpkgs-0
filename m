From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 21:47:53 +0000
Message-ID: <523179.rc3408654945@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408654945
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -228,6 +246,9 @@ async def resolve_providers(manifests) -> tuple[Set, List]:
>              version = await get_package_version(attr)
>              if version not in requirement.specifier:
>                  errors.append(f"{requirement} not satisfied by version {version}")
> +        if manifest.domain in EXTRA_DEPS:
> +            for requirement in EXTRA_DEPS[manifest.domain]:
> +                provider.available.append(requirement)

can we just get a separate attribute on provider, so we don't have to match `.optional-dependencies` in the jinja code.
