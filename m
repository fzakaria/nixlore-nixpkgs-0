From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 06 Feb 2026 14:28:33 +0000
Message-ID: <452275.rc2774436526@nixpkgs.nixlore.dev>
In-Reply-To: <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.patch.9b5c482303b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2774436526
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,88 +1,152 @@
> [...]
> +        (
> +          tree-sitter.grammarsScope.overrideScope (
> +            lib.composeExtensions lockedVersionsOverlay grammarsOverlay
> +          )
> +        );
> +
> +    # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin
> +    # See here: https://github.com/helix-editor/helix/blob/master/helix-loader/src/grammar.rs

I personally dont use Mac but is this still correct? Saw that you changed this in helix-editor/helix#14982.
