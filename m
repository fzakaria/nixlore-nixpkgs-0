From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter.allGrammars: exclude broken grammars
Date: Mon, 22 Dec 2025 09:17:22 +0000
Message-ID: <472705.rc2639198374@nixpkgs.nixlore.dev>
In-Reply-To: <472705.rc2637986307@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev> <472705.rc2637986307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705#discussion_r2639198374
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
> @@ -11,14 +11,14 @@ let
> [...]
>    # Usage:
>    # treesit-grammars.with-grammars (p: [ p.tree-sitter-bash p.tree-sitter-c ... ])
> -  with-grammars =
> -    fn:
> -    pkgs.linkFarm "emacs-treesit-grammars" (map grammarToAttrSet (fn pkgs.tree-sitter.builtGrammars));
> +  with-grammars = fn: grammarPackage (fn pkgs.tree-sitter.builtGrammars);
> +
> +  with-all-grammars = grammarPackage pkgs.tree-sitter.allGrammars;

> Typo in the commit message:

Whoops / good catch...

> If you reword your commit message, I'd consider trying to structure it in a way that doesn't need a split summary line

Copied yours (thanks!).

(I struggled to adhere to both https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions (which emphasizes that the `(pkg-name):` prefix in the single-line summary is important for CI) and the general convention of not (much) more than 50 characters max for the single-line summary (which with this package name only leaves me a few characters)... I think I'd seen this kind of split summary line elsewhere but yeah, doesn't really work here with only one word in the first half of the split).
