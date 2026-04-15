From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: reduce allocations in evalModules and mergeModules
Date: Wed, 15 Apr 2026 15:49:31 +0000
Message-ID: <510048.rc3087706474@nixpkgs.nixlore.dev>
In-Reply-To: <510048.patch.b787ee3d40fb@nixpkgs.nixlore.dev>
References: <510048@nixpkgs.nixlore.dev> <510048.patch.b787ee3d40fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510048#discussion_r3087706474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -587,9 +592,13 @@ let
> [...]
>          map toModuleGraph (filter (x: x.key != "lib/modules.nix") modules);
>      in
> -    modulesPath: initialModules: args: {
> -      modules = filterModules modulesPath (collectStructuredModules unknownModule "" initialModules args);
> -      graph = toGraph modulesPath (collectStructuredModules unknownModule "" initialModules args);
> +    modulesPath: initialModules: args:
> +    let
> +      collected = collectStructuredModules unknownModule "" initialModules args;

This was intentionally not shared so that `collected` can be garbage collected after `filterModules` returns.
`graph` is for diagnostics, not regular evaluation duties, so the sharing is not useful.

Our mistake for not documenting this!
