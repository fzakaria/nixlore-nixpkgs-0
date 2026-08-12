From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.fileset: Optimise source filters
Date: Wed, 12 Aug 2026 23:32:36 +0000
Message-ID: <549885.rc3771146835@nixpkgs.nixlore.dev>
In-Reply-To: <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
References: <549885@nixpkgs.nixlore.dev> <549885.patch.ef34f35e454a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549885#discussion_r3771146835
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -563,7 +563,8 @@ rec {
>                # or a string ("directory" or "regular", etc.) in which case it's included
>                localTree != null;
>          in
> -        recurse 0 tree;
> +        # components are axiomatically nonempty, and this lets us recurse mu

This comment looks incomplete
