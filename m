From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Sat, 03 Oct 2026 20:48:25 +0000
Message-ID: <567511.rc4174786818@nixpkgs.nixlore.dev>
In-Reply-To: <567511.r5402656675@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev> <567511.r5402656675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#discussion_r4174786818
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -29,7 +29,7 @@ merging is handled.
>  `types.pathInStore`
>  
>  :   A path that is contained in the Nix store. This can be a top-level store
> -    path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
> +    path like `pkgs.hello` or a descendant like `lib.getExe pkgs.hello`.

Similar to the `lib.getBin` part above, I think using `lib.getExe` here obscures the intent of this part of the documentation.

Perhaps write it as
> or a descendant like `"${pkgs.hello}/bin/hello"`, or more simply, `lib.getExe pkgs.hello`
