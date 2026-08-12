From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Wed, 12 Aug 2026 14:24:11 +0000
Message-ID: <549885.rc3767281532@nixpkgs.nixlore.dev>
In-Reply-To: <549885.rc3732014089@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.rc3732014089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3767281532
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -802,21 +802,34 @@ rec {
> [...]
> +        fstStr = foldl' (
> +          found: tree:
> +          if found != null then
> +            found
> +          else if isString tree then
> +            tree
> +          else
> +            null

Probably not much, but I've changed it to keep the existing null value.
