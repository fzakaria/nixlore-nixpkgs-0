From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim dont wrap lua path
Date: Thu, 19 Mar 2026 10:17:30 +0000
Message-ID: <500416.rc2959062087@nixpkgs.nixlore.dev>
In-Reply-To: <500416.r3974083575@nixpkgs.nixlore.dev>
References: <500416@nixpkgs.nixlore.dev> <500416.r3974083575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500416#discussion_r2959062087
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/module.nix b/pkgs/applications/editors/neovim/module.nix
> @@ -93,6 +93,14 @@ in
> [...]
>      };
>  
> +    luaDependencies = lib.mkOption {
> +      readOnly = true;
> +      type = lib.types.listOf (lib.types.nullOr lib.types.package);
> +      example = lib.literalExpression "[ (lp: [ lp.mpack ]) ]";
> +      description = ''
> +        Lua dependencies required by the plugins.

question: shouldn't the plugins come bundled with their dependencies (unless they're optional)?
I would assume you'd use this if your config has Lua dependencies, not your plugins.

```suggestion
        Lua dependencies.
```
