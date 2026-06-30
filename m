From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: make tree-sitter-grammars an overridable scope
Date: Tue, 30 Jun 2026 16:08:15 +0000
Message-ID: <537058.rc3500191699@nixpkgs.nixlore.dev>
In-Reply-To: <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
References: <537058@nixpkgs.nixlore.dev> <537058.patch.f88c48642903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537058#discussion_r3500191699
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
> @@ -112,7 +98,46 @@ let
> [...]
> +    #
> +    # The set carries package-set helpers (`callPackage`, `overrideScope`, …)
> +    # alongside the grammars, so prefer a grammar-only view when iterating:
> +    #   `.derivations`  attrset of every grammar derivation
> +    #   `.allGrammars`  list of non-broken grammar derivations
> +    #   `.withPlugins`  build a grammar link farm
> +  */
> +  grammarsScope = lib.makeScope newScope (

Should probably just be called `grammars`, no need to make people wonder "what is a scope" if they have no need to be aware.
