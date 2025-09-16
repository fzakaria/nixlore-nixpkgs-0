From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: submodule fix description with freeformType
Date: Tue, 16 Sep 2025 14:54:35 +0000
Message-ID: <443134.rc2352789511@nixpkgs.nixlore.dev>
In-Reply-To: <443134.rc2352155699@nixpkgs.nixlore.dev>
References: <443134@nixpkgs.nixlore.dev> <443134.rc2352155699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443134#discussion_r2352789511
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1247,7 +1247,10 @@ let
>                let
>                  docsEval = base.extendModules { modules = [ noCheckForDocsModule ]; };
>                in
> -              docsEval._module.freeformType.description or name;
> +              if docsEval._module.freeformType ? description then
> +                "open ${name} of ${docsEval._module.freeformType.description}"

> Forgot to use `optionDescriptionPhrase`. Should be fixed.

That is a good spot, but it's not what I was questioning.

I was questioning whether _this_ type should have another `descriptionClass` when it has a more complex description: when `freeformType ? description`.

I.e. adding:
```nix
descriptionClass = if docsEval._module.freeformType ? description then ... else ...;
```
...to the `mkOptionType` call.
