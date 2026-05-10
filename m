From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 10 May 2026 18:15:45 +0000
Message-ID: <517881.rc3215297051@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3214568128@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3214568128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3215297051
X-GitHub-Login: llakala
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

Still seems smart to use concatMap. Will do when I get home.
