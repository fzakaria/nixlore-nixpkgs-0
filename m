From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:28:30 +0000
Message-ID: <550095.rc4861575552@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.49cee1da8364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861575552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209182830.51OFF6uhDd-izdurlQtkHcrTUmYYJqP5mu03dwZ8jbE@z>

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -26,6 +35,31 @@ let
> [...]
>    ) modelDrvs;
> +
> +  customNodeName =
> +    node:
> +    let
> +      name = node.passthru.comfyui.installName or null;
> +    in
> +    if name == null then node.pname else name;

```suggestion
  customNodeName =
    node:
    node.passthru.comfyui.installName or node.pname;
```
