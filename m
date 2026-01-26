From: "notalltim" <notalltim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Mon, 26 Jan 2026 02:43:00 +0000
Message-ID: <476219.rc2726202002@nixpkgs.nixlore.dev>
In-Reply-To: <476219.rc2672582038@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev> <476219.rc2672582038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#discussion_r2726202002
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -152,12 +152,15 @@ let
> [...]
>          mergedPayload = f.binOp f.payload f'.payload;
>  
> +        hasAttrNonNull = attr: set: set ? ${attr} && set.${attr} != null;
> +
>          hasPayload =
> -          assert (f'.payload != null) == (f.payload != null);
> -          f.payload != null;
> +          assert (hasAttrNonNull "payload" f') == (hasAttrNonNull "payload" f);

Reverted change to `hasPayload`
