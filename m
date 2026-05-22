From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Fri, 22 May 2026 22:43:28 +0000
Message-ID: <523179.rc3291508513@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3291508513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -223,6 +229,9 @@ async def resolve_providers(manifests) -> Set:
>              version = await get_package_version(attr)
>              if version not in requirement.specifier:
>                  errors.append(f"{requirement} not satisfied by version {version}")
> +        if manifest.domain in EXTRA_DEPS:

EXTRA_DEPS are now no longer matched against the requirements and unconditionally added to the providers. This is the basis for the sendspin hack above.
