From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: set default boot entry even when target is outside configurationLimit
Date: Wed, 30 Sep 2026 14:40:10 +0000
Message-ID: <525093.rc4145856079@nixpkgs.nixlore.dev>
In-Reply-To: <525093.patch.bc36f2e2ca0f@nixpkgs.nixlore.dev>
References: <525093@nixpkgs.nixlore.dev> <525093.patch.bc36f2e2ca0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525093#discussion_r4145856079
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -473,6 +474,18 @@ def get_profiles() -> list[str]:
> [...]
> +
> +
> +def get_default_generation(default_config: Path) -> SystemIdentifier | None:
> +    for profile in [None, *get_profiles()]:
> +        for gen in reversed(get_generations(profile, limit=0)):
> +            if generation_toplevel(gen) == default_config:
> +                return gen
> +    return None

A specialisation of a generation outside the limit isn't covered yet: only generation toplevels are compared here, so `.../specialisation/<name>/bin/switch-to-configuration boot` still ends with `default nixos-*`. Reusing the main loop's check, the bootspec `init` of the generation and of each of its specialisations, covers that and keeps a single definition of "is the default". This goes together with the suggestion further down, which removes the last caller of `generation_toplevel`:
```suggestion
def is_default_generation(gen: SystemIdentifier, default_config: Path) -> bool:
    bootspec = get_bootspec(gen.profile, gen.generation)
    if bootspec is None:
        return False
    return any(
        Path(spec.init).parent == default_config
        for spec in [bootspec, *bootspec.specialisations.values()]
    )


def get_default_generation(default_config: Path) -> SystemIdentifier | None:
    for profile in [None, *get_profiles()]:
        for gen in reversed(get_generations(profile, limit=0)):
            if is_default_generation(gen, default_config):
                return gen
    return None
```
