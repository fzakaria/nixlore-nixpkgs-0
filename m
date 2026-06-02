From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Tue, 02 Jun 2026 20:45:53 +0000
Message-ID: <525519.rc3344312489@nixpkgs.nixlore.dev>
In-Reply-To: <525519.patch.9eccc1e26999@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev> <525519.patch.9eccc1e26999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#discussion_r3344312489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1261,18 +1261,44 @@ rec {
> [...]
> +          self: loc: defs:
> +          let
> +            inherit (self.v2 { inherit loc defs; }) headError value;
> +          in
> +          if headError.causedByMixedNulls or false then throw headError.message else value;
> +        v2 =
> +          { loc, defs }:
> +          if all (def: def.value != null) defs then

`v2` has more stuff to it, so I wouldn't expect the performance to hover around equal or better, but there's a bit more you could try and compare.

One is returning the attrset before calling any functions. This eliminates some evaluation if something forces the `merge.v2` call but no attribute. Unlikely to be an improvement because of that "but".
Pull out the attrset construction
```nix
{ loc, defs }:
let
  err = ...;
in
{
  value = if err != null then throw err else ...;
  headError = ...;
  valueMeta = ...;
}
```
Another one is front-loading the `elemType.merge?v2` conditional. I would expect a slight improvement from this:
```nix
merge.v2 =
  if elemType.merge ? v2 then
     { loc, defs }:
     if all (def: def.value != null) then
        ...
     else
        ... # common error case, duplicated
  else
     { loc, defs }:
     if all (def: def.value != null) then
       ... else
       ...  # common error case , duplicated
       ;
```
Final variation is calling `filter` again, like on `master`. Maybe you've already tried this. As mentioned, `length` is O(1).
