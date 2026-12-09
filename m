From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:32:09 +0000
Message-ID: <550095.rc4861623200@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861623200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183209.Zi5oYyMWnXG6W-JZflzs0HpIUP7xHN7HUFJ-7qW4eEU@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -207,6 +280,19 @@ in
> [...]
> +        # A manual node may contain its own symlinks into the store, so do not recurse.
> +        while IFS= read -r -d "" link; do
> +          if [[ "$(readlink "$link")" == ${lib.escapeShellArg builtins.storeDir}/* ]]; then
> +            rm "$link"
> +          fi
> +        done < <(find "${cfg.dataDir}/custom_nodes" -mindepth 1 -maxdepth 1 -type l -print0)
> +
> +        # Rebuild custom node symlinks; refuse to overwrite manually installed nodes.

```suggestion
        # Rebuild custom node symlinks
```
