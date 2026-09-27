From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 12:39:50 +0000
Message-ID: <559742.rc4115362706@nixpkgs.nixlore.dev>
In-Reply-To: <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev> <559742.patch.77df6ad122e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#discussion_r4115362706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -98,6 +176,20 @@ in
>              cp --no-preserve=all -r ${cfg.package}/share/comfyui/$d "${cfg.dataDir}/"
>            fi
>          done
> +
> +        # Remove all model symlinks pointing into /nix/store,
> +        # then rebuild the managed ones below,
> +        # so removed declarations no longer leave stale entries.

```suggestion
        # Remove all symlinks pointing into /nix/store, then relink them, so that no stale ones are left behind.
```
