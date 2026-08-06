From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 21:37:30 +0000
Message-ID: <549885.rc3732015975@nixpkgs.nixlore.dev>
In-Reply-To: <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3732015975
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -802,21 +802,34 @@ rec {
> [...]
> +    if length trees == 1 then
> +      # The union of a single tree simply returns the first element
> +      head trees
> +    else
> +      let
> +        # Like lib.findFirstIndex but without indexing.
> +        # This is a hot path so the indexing arithmetic adds up.
> +        fstStr = foldl' (

Nit - I think this would be a little more readable if it was called `firstStr`, but not that picky.
