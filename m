From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Sat, 24 Oct 2026 11:26:20 +0000
Message-ID: <577256.rc4366978678@nixpkgs.nixlore.dev>
In-Reply-To: <577256.rc4351081089@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev> <577256.rc4351081089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256#discussion_r4366978678
X-GitHub-Login: zimbatm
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

All types have getSubModules, but not all options have a type attribute. Eg: mkRemovedOptionModule and mkRenamedOptionModule don't have one.
