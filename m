From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Mon, 09 Feb 2026 09:25:35 +0000
Message-ID: <452275.rc2781546952@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2774436526@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2774436526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2781546952
X-GitHub-Login: aciceri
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

Yes because there haven't been new releases since when that PR has been merged. However good catch, I wrote that comment before working on the PR, I just updated the comment linking to the PR instead and saying to switch to `.dylib` once the fix reaches a release.

By the way I'm also not a mac person but I've tried building and running on darwin remote machines I've access to (both `x86_64` and `aarch64` and it works also with `.so`, the files are built as darwin dynamic libraries, it's just a matter of extensions convention).
