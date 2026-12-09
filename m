From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:29:31 +0000
Message-ID: <550095.rc4861588942@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861588942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209182931.2gyEwdDB9dczrK4TXuiUT4YO2d3rI1mzy43jk6L2nfQ@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -26,6 +35,31 @@ let
> [...]
> +    ''
> +      target=${lib.escapeShellArg target}
> +      if [[ -e "$target" || -L "$target" ]]; then
> +        echo "ComfyUI custom node name collision: $target" >&2
> +        exit 1
> +      fi
> +      ln -sn -- ${lib.escapeShellArg (toString node)} "$target"
> +    ''

```suggestion
      target = lib.escapeShellArg "${cfg.dataDir}/custom_nodes/${name}";
    in
    ''
      if [[ -e "${target}" || -L "${target}" ]]; then
        echo "ComfyUI custom node name collision: ${target}" >&2
        exit 1
      fi
      ln -sn -- ${lib.escapeShellArg (toString node)} "${target}"
    ''
```
