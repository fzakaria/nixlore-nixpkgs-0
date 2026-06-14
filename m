From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 01:04:00 +0000
Message-ID: <523179.rc3408838239@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408627894@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408627894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408838239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -227,22 +232,30 @@ async def resolve_providers(manifests) -> Set:
> [...]
>          print("\n - ", end="")
>          print("\n - ".join(errors))
> -    return providers
>  
> +    builtins = list()
> +    for manifest in manifests:
> +        if manifest.builtin:
> +            builtins.append(manifest.domain)

Go does not have such fancy language features 😂
