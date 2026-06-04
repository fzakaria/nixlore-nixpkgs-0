From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Thu, 04 Jun 2026 23:16:27 +0000
Message-ID: <523179.rc3359427430@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3359427430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -223,26 +246,37 @@ async def resolve_providers(manifests) -> Set:
> [...]
> +                provider.available.append(requirement)
>          providers.add(provider)
>      if errors:
>          print("\n - ", end="")
>          print("\n - ".join(errors))
> -    return providers
>  
> +    builtins = list()

```suggestion
    builtins = set()
```

If you can make it a set, there is rarely a good reason to make it a list.
