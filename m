From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 10 May 2026 12:48:12 +0000
Message-ID: <517881.rc3214867572@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3214568128@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3214568128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3214867572
X-GitHub-Login: hsjobeki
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

fyi: afaik this code shouldn't be load bearing. Its not used by the module system. 
I found one call site in assertions, which is still a bit annoying though.
