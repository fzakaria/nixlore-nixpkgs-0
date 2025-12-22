From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter.allGrammars: exclude broken grammars
Date: Mon, 22 Dec 2025 20:14:16 +0000
Message-ID: <472705.rc2641119018@nixpkgs.nixlore.dev>
In-Reply-To: <472705.rc2637986307@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev> <472705.rc2637986307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705#discussion_r2641119018
X-GitHub-Login: MattSturgeon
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

Yeah, it can be a real struggle and not everyone puts this much thought into their commit messages, so you _will_ see bad examples in the wild.

Nixpkgs doesn't enforce the traditional 50-char limit, so you can write a longer summary line if you like. But it's still best to avoid it. If it gets too long (>72chars iirc) the GitHub UI will soft-wrap it, and `git log` will render poorly in some terminals.

As a rule of thumb, I try to make up for the lack of space in the summary by putting the detail into the body.

The fact you have these guidelines and best practices in mind to begin with, means you're already thinking the right way.
