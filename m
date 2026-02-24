From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Tue, 24 Feb 2026 22:15:04 +0000
Message-ID: <493346.rc2849810367@nixpkgs.nixlore.dev>
In-Reply-To: <493346.patch.2aece72a59c8@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev> <493346.patch.2aece72a59c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#discussion_r2849810367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -13,12 +13,30 @@
>    lockedGrammars ? lib.importJSON ./grammars.json,
>    grammarsOverlay ? (
>      final: prev: {
> -      tree-sitter-sql = prev.tree-sitter-sql.override {
> +      tree-sitter-beancount = prev.tree-sitter-beancount.override {
> +        excludeBrokenTreeSitterJson = false;

I would have preferred `overrideAttrs` (more discoverable in a repl) but  there is a `// removeAttrs args [     "excludeBrokenTreeSitterJson"` that escaped my review when merging the previous one.
