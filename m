From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: set default boot entry even when target is outside configurationLimit
Date: Wed, 30 Sep 2026 14:42:23 +0000
Message-ID: <525093.rc4145878458@nixpkgs.nixlore.dev>
In-Reply-To: <525093.patch.bc36f2e2ca0f@nixpkgs.nixlore.dev>
References: <525093@nixpkgs.nixlore.dev> <525093.patch.bc36f2e2ca0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525093#discussion_r4145878458
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -559,6 +572,18 @@ def install_bootloader(args: argparse.Namespace) -> None:
> [...]
> +    # the requested configuration from getting an entry and becoming the default.
> +    # Re-add it; otherwise the `if is_default` branch below never runs and the
> +    # default boot entry is silently left unchanged.
> +    resolved_default_config = default_config.resolve()
> +    if not any(generation_toplevel(gen) == resolved_default_config for gen in gens):
> +        default_gen = get_default_generation(resolved_default_config)
> +        if default_gen is not None:
> +            gens.append(default_gen)

Goes together with the suggestion above, which removes `generation_toplevel`: call the helper directly, and re-add the generation only when it isn't already in `gens`:

```suggestion
    default_gen = get_default_generation(default_config)
    if default_gen is not None and default_gen not in gens:
        gens.append(default_gen)
```
