From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 20:47:46 +0000
Message-ID: <513858.rc3213871773@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213730344@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213730344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213871773
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -468,24 +468,44 @@ let
> [...]
> -        );
> +        buildBuildOutputs =
> +          if depsBuildBuild == [ ] then
> +            [ ]
> +          else
> +            map (drv: getDev drv.__spliced.buildBuild or drv) (
> +              checkDependencyList "depsBuildBuild" depsBuildBuild
> +            );

I just tried this with this new version of the function:
```nix
  positions: splicedName: name: deps:
  map (
    dep:
    assert
      isSingularDependency dep
      # iterate again with the index if an invalid type was passed, or we
      # need to recurse into a sublist. making sublists take longer is
      # worth it, since nobody uses them and handling them makes normal
      # dependencies slower
      || seq (foldl' (
        index: dep:
        if isSingularDependency dep then
          index + 1
        else if isList dep then
          seq (checkDependencyList' ([ index ] ++ positions) splicedName name dep) (index + 1)
        else
          throw "Dependency is not of a valid type: ${
            concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
          }${name} for ${attrs.name or attrs.pname}"
      ) 1 deps) true;
    getDev (dep.__spliced.${splicedName} or dep)
  ) deps;
```
The `pkgs.git` diff is:
```json
{
  "attrset": {
    "lookups": -11,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": -73
  },
  "memory": {
    "envs": 17792,
    "list": 0,
    "sets": 0,
    "symbols": 11,
    "values": -17792,
    "total": 11
  },
  "speed": {
    "primops": -1112,
    "functionCalls": 1112,
    "thunksMade": -1112,
    "thunksAvoided": 2887
  }
}
```
I could probably improve on this. We could save the extra function calls by only taking one name, and doing a lookup on some global attrset that maps `depsBuildTargetPropagated` to `buildTarget`. Something for another PR, though.
