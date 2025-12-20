From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: filter broken grammars
Date: Sat, 20 Dec 2025 13:02:31 +0000
Message-ID: <471954.rc2637104114@nixpkgs.nixlore.dev>
In-Reply-To: <471954.rc2630491815@nixpkgs.nixlore.dev>
References: <471954@nixpkgs.nixlore.dev> <471954.rc2630491815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471954#discussion_r2637104114
X-GitHub-Login: marienz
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

I fixed it for `emacsPackages.treesit-grammars.with-all-grammars` with #472609 before seeing this PR (by doing what I think jopejoe1 is suggesting).

If someone's specifically referring to a broken grammar somewhere (along the lines of `emacsPackages.treesit-grammars.with-grammars (p: [p.tree-sitter-razor])` they'll currently get a "Package ‘tree-sitter-razor-0-unstable-2016-07-08’ ... is marked as broken" error. With this pr, they'll get "attribute 'tree-sitter-razor' missing".

I'd argue the former error is better. But packages like `with-all-grammars` become useless if they allow broken grammars through, hence filtering there.

If there aren't that many things similar to `with-all-grammars` maybe fixing just those is sufficient? That'd mean [pkgs.tree-sitter.allGrammars](https://github.com/NixOS/nixpkgs/blob/b0aa378955504b7aa54228e426c00d1674ba5ca8/pkgs/development/tools/parsing/tree-sitter/default.nix#L101) (fixing that also fixes `diffsitter`) and possibly the similar `allGrammars` in `nvim-treesitter` (although I can't currently get that one to break, looks like it uses an nvim-treesitter-specific set of grammars as input which currently doesn't contain any broken ones), anything else?

See #472705 for what that looks like: if that approach looks reasonable I can send that for review.
