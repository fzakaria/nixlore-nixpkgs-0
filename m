From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.attrsets: performance improvements
Date: Sat, 08 Aug 2026 08:00:26 +0000
Message-ID: <523872.rc3740298704@nixpkgs.nixlore.dev>
In-Reply-To: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev> <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872#discussion_r3740298704
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -868,13 +868,18 @@ rec {
> [...]
> -    else if isAttrs attrs then
> -      concatMap (collect pred) (attrValues attrs)
> -    else
> -      [ ];
> +    pred:
> +    let
> +      recurse =
> +        attrs:

Note to myself, check if this is the right tradeoff.
