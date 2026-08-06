From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 21:42:19 +0000
Message-ID: <549885.rc3732034706@nixpkgs.nixlore.dev>
In-Reply-To: <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3732034706
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -353,7 +353,17 @@ rec {
> [...]
> +        normalisedSubtrees = mapAttrs (
> +          name: subtree:
> +          # Only directories needs to be recursed into.
> +          # Files are either null (excluded) or a file type string (included),
> +          # which are already normalised & avoids the thunk allocation for the
> +          # path concatenation below
> +          if subtree == "directory" || isAttrs subtree then
> +            _normaliseTreeFilter (path + "/${name}") subtree

We're now doing the check twice for subtrees that _are_ directories or attrsets. Perhaps we could rewrite this to use a `recurse` function, so that it gets checked once at the toplevel for the function, and we avoid checking twice for all recursive calls?
