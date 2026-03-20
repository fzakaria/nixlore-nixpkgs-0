From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim dont wrap lua path
Date: Fri, 20 Mar 2026 00:15:31 +0000
Message-ID: <500416.rc2963388308@nixpkgs.nixlore.dev>
In-Reply-To: <500416.rc2959062087@nixpkgs.nixlore.dev>
References: <500416@nixpkgs.nixlore.dev> <500416.rc2959062087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500416#discussion_r2963388308
X-GitHub-Login: teto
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

the way I use it here it's a readonly option that saves the dependencies of the plugin. It's a form of typechecking, making the usage of `makeVimPackageInfo` more pleasant in my experience.
It's not something you set yourself (which is probably `extraLuaPackages` in the neovim wrapper).
