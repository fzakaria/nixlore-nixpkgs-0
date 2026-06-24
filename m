From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.lists: performance improvements
Date: Wed, 24 Jun 2026 22:03:19 +0000
Message-ID: <522834.rc3470580809@nixpkgs.nixlore.dev>
In-Reply-To: <522834.rc3470423678@nixpkgs.nixlore.dev>
References: <522834@nixpkgs.nixlore.dev> <522834.rc3470423678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522834#discussion_r3470580809
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -442,7 +445,11 @@ rec {
> [...]
>      :::
>    */
> -  flatten = x: if isList x then concatMap (y: flatten y) x else [ x ];
> +  flatten =
> +    let
> +      recurse = x: if isList x then concatMap recurse x else [ x ];
> +    in
> +    concatMap recurse;

Sure.
