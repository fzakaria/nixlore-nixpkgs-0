From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.trivial: save attrset lookups in highly used functions
Date: Mon, 18 May 2026 02:36:11 +0000
Message-ID: <520296.rc3256036550@nixpkgs.nixlore.dev>
In-Reply-To: <520296.patch.bb71feaec136@nixpkgs.nixlore.dev>
References: <520296@nixpkgs.nixlore.dev> <520296.patch.bb71feaec136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520296#discussion_r3256036550
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1123,7 +1122,11 @@ in
> [...]
>      ```
>    */
> -  isFunction = f: builtins.isFunction f || (f ? __functor && isFunction (f.__functor f));
> +  isFunction =
> +    let
> +      isFunction = builtins.isFunction;
> +    in
> +    f: isFunction f || (f ? __functor && isFunction (f.__functor f));

Not related to this PR.

I'm wondering why we're doing partial application of the `__functor`?
I think that:
```nix
  isFunction = let
    inherit (builtins) isFunction;
  in f: isFunction f || isFunction (f.__functor or null);
```
is sufficient without a function application? That also saves on a lookup.
