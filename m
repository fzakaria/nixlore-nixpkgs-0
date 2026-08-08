From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Sat, 08 Aug 2026 18:11:48 +0000
Message-ID: <550095.rc3741280831@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r3741280831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260808181148.HaHUZHWU6W7ERqa8ihZAVzOv3EebI_wRihzVp6bCEHk@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -48,6 +112,97 @@ in
> [...]
> +              };
> +              installPaths = lib.mkOption {
> +                type = lib.types.coercedTo lib.types.str (lib.singleton) (lib.types.listOf lib.types.str);
> +                description = ''
> +                  List of target subdirectory names below `models/`, such as `upscale_models`, `loras`, `checkpoints`.
> +                  Write bare directory names (the module assembles them into `models/<installPath>`,
> +                  one symlink per install path); a single string is also accepted and upgraded to a one-element list.
> +                  Directory names must be single-level (no `/`, module assertion).

```suggestion
```
that should be part of the type
