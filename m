From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: filter broken grammars
Date: Thu, 18 Dec 2025 12:42:34 +0000
Message-ID: <471954.rc2630915562@nixpkgs.nixlore.dev>
In-Reply-To: <471954.rc2630491815@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev> <471954.rc2630491815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954#discussion_r2630915562
X-GitHub-Login: andresilva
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

It's not obvious to me why that's a bad thing? Your suggestion still leads to other broken packages that use `builtGrammars` (`pythonPackages.tree-sitter-grammars`, top-level `tree-sitter-grammars`, `diffsitter`, `nvim-treesitter`). The idea was to filter at the source, to avoid having this redundant filter everywhere `builtGrammars` is used.
