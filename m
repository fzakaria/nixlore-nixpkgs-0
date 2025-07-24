From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: 20.0 -> 21.0
Date: Thu, 24 Jul 2025 13:34:12 +0000
Message-ID: <428050.rc2228542587@nixpkgs.nixlore.dev>
In-Reply-To: <428050.patch.d2bf2674c8f2@nixpkgs.nixlore.dev>
References: <428050@nixpkgs.nixlore.dev> <428050.patch.d2bf2674c8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428050#discussion_r2228542587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -508,19 +508,26 @@ builtins.intersectAttrs super {
> [...]
> +      nextLlvmAttr = "llvmPackages_${toString (chosenLlvmVersion + 1)}";
> +      shouldUpgrade =
> +        pkgs ? ${nextLlvmAttr} && (lib.strings.match ".+rc.+" pkgs.${nextLlvmAttr}.llvm.version) == null;
>      in
> -    lib.warnIf (pkgs ? "llvmPackages_${toString nextLlvmVersion}")
> +    lib.warnIf shouldUpgrade
>        # This package can be updated by changing the version constraint in
>        # configuration-hackage2nix/main.yaml and regenerating the haskellPackages set.

This commented is outdated now. The update should be via `chosenLlvmVersion`, right?
