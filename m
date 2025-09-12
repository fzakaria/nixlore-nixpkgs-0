From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Fri, 12 Sep 2025 23:46:50 +0000
Message-ID: <441204.rc2345624022@nixpkgs.nixlore.dev>
In-Reply-To: <441204.patch.c8407c959a0e@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.patch.c8407c959a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2345624022
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/initial-packages.nix b/pkgs/development/haskell-modules/initial-packages.nix
> @@ -3,4 +3,12 @@ args@{
>    lib,
>    callPackage,
>  }:
> -self: (import ./hackage-packages.nix args self)
> +self:
> +(import ./hackage-packages.nix args self)
> +// lib.genAttrs (lib.importJSON ./configuration-hackage2nix/excluded.json).excluded-packages (

Why not do a more extreme version of this

```nix
lib.optionalAttrs config.allowAliases (lib.genAttrs …)
```

CI would flag issues with this that would otherwise stay hidden and it should be a bit faster.
