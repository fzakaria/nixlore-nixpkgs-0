From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Sat, 13 Sep 2025 00:19:56 +0000
Message-ID: <441204.rc2345647445@nixpkgs.nixlore.dev>
In-Reply-To: <441204.rc2345624022@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev> <441204.rc2345624022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#discussion_r2345647445
X-GitHub-Login: emilazy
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

(Not directly related: consider `let foo = builtins.fromJSON (builtins.readFile …).foo; in …` *outside* of any lambda, which will benefit from the import cache.)
