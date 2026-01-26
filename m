From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: adjust overrides to stack 3.9.1
Date: Mon, 26 Jan 2026 11:29:32 +0000
Message-ID: <483395.rc2727257323@nixpkgs.nixlore.dev>
In-Reply-To: <483395.patch.a7ed61ebf761@nixpkgs.nixlore.dev>
References: <483395@nixpkgs.nixlore.dev> <483395.patch.a7ed61ebf761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483395#discussion_r2727257323
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -68,6 +68,51 @@ in
> [...]
> +        # compiling Setup.hs since it depends on Cabal >= 3.14.
> +        # ATTN: This override assumes we are using GHC 9.10.3 since we need
> +        # to give an exact Cabal version at the GHC (!) command line.
> +        # FIXME(@sternenseemann): make direct argument to generic-builder.nix
> +        env = drv.env or { } // {
> +          setupCompileFlags = lib.concatStringsSep " " [
> +            "-hide-package"
> +            "Cabal-syntax-3.12.1.0"

It’s probably not worth it, but I wonder whether we can extract the Cabal(-syntax) version somehow from the context.
