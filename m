From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:04:39 +0000
Message-ID: <550095.rc3741268124@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741268124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808180439.3hlDW-uEvc4RUsUvLYZOqaBlimqiHGLJHqO2fBQWr70@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -67,13 +247,30 @@ in
> [...]
> +            cp --no-preserve=all -r ${package}/share/comfyui/$d /var/lib/comfyui/
> +          fi
> +        done
> +
> +        # preStart relies on bash features (readarray/[[/process substitution);
> +        # NixOS's /bin/sh is bash, same pattern as home-assistant.
> +        # Remove stale symlinks pointing into /nix/store (module-managed entries whose declarative definition was removed).
> +        # Real files and non-store links are left untouched (non-declarative coexistence).

```suggestion
        # Remove stale symlinks pointing into /nix/store, which are module-managed entries whose declarative definition was removed.
```
