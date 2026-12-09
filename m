From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:33:34 +0000
Message-ID: <550095.rc4861641247@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861641247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183334._hjZLqWRTOE9yBW4wcOaKApNdPAPk97WNmYqgyevXHI@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -207,6 +280,19 @@ in
>  
>          # Rebuild model symlinks
>          ${modelSymlinks}
> +
> +        mkdir -p "${cfg.dataDir}/custom_nodes"
> +
> +        # Remove only the links managed by this module, and only at the top level.
> +        # A manual node may contain its own symlinks into the store, so do not recurse.

```suggestion
        # Remove one level deep symlinks into the nix store
```
