From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 12:20:47 +0000
Message-ID: <517843.rc3214834121@nixpkgs.nixlore.dev>
In-Reply-To: <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.patch.db9c713393c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3214834121
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -653,10 +663,7 @@ rec {
>        let
>          res = mergeOneOption loc defs;
>        in
> -      if builtins.isPath res || (builtins.isString res && !builtins.hasContext res) then
> -        toDerivation res
> -      else
> -        res;
> +      if isDerivation res then res else toDerivation res;

this is not really equivalent? I wonder if that would break anyone downstream.

I would ask to defer breaking changes into a seperate PR so we can discuss migration strategy. I think this is a sound change. I'm just not sure if anyone sits in the edge case and relies on res beeing passed through as is.

New behavior: always a derivation

Old behavior: `!builtins.isPath res && (!builtins.isString res || builtins.hasContext res)` 
In words: everything that is not a path or a string is passed through as is.

Unfortunately check is not exercised for freeformType. So the assumption `isDerivation res || isStorePath res` does not hold for the inputs of merge.
