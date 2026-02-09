From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 09 Feb 2026 14:58:45 +0000
Message-ID: <452275.rc2783117676@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2782810215@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2782810215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2783117676
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
> @@ -1,88 +1,154 @@
> [...]
> +          tree-sitter.grammarsScope.overrideScope (
> +            lib.composeExtensions lockedVersionsOverlay grammarsOverlay
> +          )
> +        );
> +
> +    # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin
> +    # See here: https://github.com/helix-editor/helix/pull/14982
> +    # Switch to `.dylib` once the fix above reaches the next release.

Yeah I meant using that, not using `.dylib` unconditionally obviously. However better to be explicit, it wasn't clear at all, thanks for noticing.
