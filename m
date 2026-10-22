From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Thu, 22 Oct 2026 16:51:08 +0000
Message-ID: <577256.rc4351081089@nixpkgs.nixlore.dev>
In-Reply-To: <577256.patch.2879df53b88d@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev> <577256.patch.2879df53b88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256#discussion_r4351081089
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1051,74 +1047,85 @@ let
> [...]
> +        line = null;
> +        column = null;
>        };
>  
> +  declaredSubmodules =
> +    opt:
> +    let
> +      getSubModules = opt.options.type.getSubModules or null;

This should not be needed the mkOptionType constructor ensures existence. Unless this code needs some compatibility with code that predates that constructor.
