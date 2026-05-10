From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 10 May 2026 08:29:19 +0000
Message-ID: <517881.rc3214568128@nixpkgs.nixlore.dev>
In-Reply-To: <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.patch.89a82e0ec77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3214568128
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1509,23 +1508,21 @@ let
> [...]
> -              }
> -            )) (pushDownProperties value)
> -          ) opt.definitionsWithLocations
> -        )
> +      defsByAttr = concatLists (
> +        concatMap (
> +          { value, ... }@def:
> +          map (mapAttrsToList (

Couldn't the `map` here be replaced by a `concatMap` to eliminate the outer call to `concatLists`?
