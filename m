From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Thu, 06 Aug 2026 21:38:46 +0000
Message-ID: <549885.rc3732020876@nixpkgs.nixlore.dev>
In-Reply-To: <549885.rc3732009080@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.rc3732009080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3732020876
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -802,21 +802,34 @@ rec {
> [...]
> -    in
> -    if stringIndex != null then
> +    if length trees == 1 then
> +      # The union of a single tree simply returns the first element
> +      head trees
> +    else
> +      let
> +        # Like lib.findFirstIndex but without indexing.

I guess the code used findFirstIndex instead of findFirst, but if findFirst was more sane, we could've used that instead.
