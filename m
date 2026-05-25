From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Mon, 25 May 2026 12:38:06 +0000
Message-ID: <523179.rc3298180067@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3298180067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/update-providers.py b/pkgs/by-name/mu/music-assistant/update-providers.py
> @@ -223,26 +244,37 @@ async def resolve_providers(manifests) -> Set:
> [...]
>      if errors:
>          print("\n - ", end="")
>          print("\n - ".join(errors))
> -    return providers
>  
> +    builtins = list()
> +    for manifest in manifests:
> +        if manifest.builtin:

We could also check if the provider cannot be disabled (https://github.com/music-assistant/models/blob/1.1.119/music_assistant_models/provider.py#L37) but that would only remove sounddevice (https://github.com/search?q=repo%3Amusic-assistant%2Fserver%20allow_disable&type=code) so I would keep it as is.
