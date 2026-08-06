From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 21:37:00 +0000
Message-ID: <549885.rc3732014089@nixpkgs.nixlore.dev>
In-Reply-To: <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3732014089
X-GitHub-Login: llakala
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

I wonder if it would make any difference to keep `acc` here instead of a new `null`. Just an idle curiosity.
