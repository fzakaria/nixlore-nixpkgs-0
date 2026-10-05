From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add an extraPackages option and drop withManager
Date: Mon, 05 Oct 2026 10:45:01 +0000
Message-ID: <570398.rc4183120509@nixpkgs.nixlore.dev>
In-Reply-To: <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
References: <570398@nixpkgs.nixlore.dev> <570398.patch.bb676db519bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570398#discussion_r4183120509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
> @@ -138,6 +150,21 @@ in
>            Files placed manually in the `models` directory are left untouched.
>          '';
>        };
> +
> +      extraPackages = lib.mkOption {
> +        type = lib.types.functionTo (lib.types.listOf lib.types.package);
> +        default = _: [ ];
> +        defaultText = lib.literalExpression "python3Packages: with python3Packages; [ ]";

```suggestion
        defaultText = lib.literalExpression "ps: with ps; [ ]";
```
lets not suggest to shadow that package set
