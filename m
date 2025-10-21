From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: improve docs for 'lib.attrsets.recursiveUpdateUntil'
Date: Tue, 21 Oct 2025 15:15:26 +0000
Message-ID: <454140.rc2448727843@nixpkgs.nixlore.dev>
In-Reply-To: <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
References: <454140@nixpkgs.nixlore.dev> <454140.patch.eda04ce64e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454140#discussion_r2448727843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1628,26 +1628,29 @@ rec {
> [...]
>      # Inputs
>  
>      `pred`
>  
> -    : Predicate, taking the path to the current attribute as a list of strings for attribute names, and the two values at that path from the original arguments.
> +    : Predicate function (`path -> lhs -> rhs -> Bool`)
> +
> +      taking the path to the current attribute as a list of strings for attribute names, and the two values at that path from the original arguments.

While trying to formalize the nice property at the bottom of my suggestion, I realized that `lhs` was ambiguous.
Also the type signature was conflating types and identifiers.

```suggestion
    : Predicate function (of type `List String -> Any -> Any -> Bool`)

      Inputs:
      - `path : List String`: the path to the current attribute as a list of strings for attribute names
      - `lhsAtPath : Any`: the value at that path in `lhs`; same as `getAttrFromPath path lhs`
      - `rhsAtPath : Any`: the value at that path in `rhs`; same as `getAttrFromPath path rhs`
      
      Output:
      - `true`: `path` points to a value in the mapping, and `rhsAtPath` will appear in the return value of `recursiveUpdateUntil`
      - `false`: `path` is part of the nesting structure and will be an attrset in the return value of `recursiveUpdateUntil`

      `pred` is only called for `path`s that extend prefixes for which `pred` returned `false`. More formally, for any `subpath` the following holds:

      ```nix
      lib.lists.hasPrefix subpath path && subpath != path ->
        !pred subpath (getAttrFromPath subpath lhs) (getAttrFromPath subpath rhs)
      ```
```
