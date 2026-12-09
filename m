From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:37:43 +0000
Message-ID: <550095.rc4861697870@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861697870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209183743.qDkzIgPeTuAxC_HycJnG_CfU9wkqtMeDqIMa9pdj5ZM@z>

> diff --git a/pkgs/by-name/co/comfyui/build-custom-node.nix b/pkgs/by-name/co/comfyui/build-custom-node.nix
> @@ -0,0 +1,59 @@
> [...]
> +        args.installPhase or ''
> +          runHook preInstall
> +
> +          mkdir -p $out
> +          cp -r . $out/
> +
> +          # Every directory-style ComfyUI node has an __init__.py at its root.
> +          test -f $out/__init__.py

```suggestion
          if [[ ! -f $out/__init__.py ]]; then
            echo "Required \$out/__init__.py is missing"
            exit 1
          fi
```
