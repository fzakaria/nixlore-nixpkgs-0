From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.types: small performance improvements
Date: Sun, 10 May 2026 18:16:37 +0000
Message-ID: <517843.rc3215298019@nixpkgs.nixlore.dev>
In-Reply-To: <517843.rc3214834121@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev> <517843.rc3214834121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843#discussion_r3215298019
X-GitHub-Login: llakala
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

Gotcha, I assumed check would always go through. I'll revert it.
