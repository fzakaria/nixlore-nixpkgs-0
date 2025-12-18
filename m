From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: filter broken grammars
Date: Thu, 18 Dec 2025 10:37:19 +0000
Message-ID: <471954.rc2630491815@nixpkgs.nixlore.dev>
In-Reply-To: <471954.patch.4801985da715@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev> <471954.patch.4801985da715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954#discussion_r2630491815
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -67,7 +66,9 @@ let
> 
>      Use pkgs.tree-sitter-grammars.<name> to access.
>    */
> -  builtGrammars = lib.mapAttrs (_: lib.makeOverridable buildGrammar) grammars;
> +  builtGrammars = lib.mapAttrs (_: lib.makeOverridable buildGrammar) (
> +    lib.filterAttrs (_: g: !(g.meta.broken or false)) grammars

This is the wrong location to fix this, as changing this would cause us having a diffrent package list depending on platforms.

Instead it shouod be changed at the location where this is getting used:

https://github.com/NixOS/nixpkgs/blob/1306659b587dc277866c7b69eb97e5f07864d8c4/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix#L23
