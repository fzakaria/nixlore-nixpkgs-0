From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Wed, 29 Apr 2026 12:45:38 +0000
Message-ID: <513858.rc3161062810@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3160168443@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3160168443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3161062810
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -427,17 +429,24 @@ let
> [...]
> -          else if isList dep then
> -            checkDependencyList' ([ index ] ++ positions) name dep
> -          else
> -            throw "Dependency is not of a valid type: ${
> -              concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
> -            }${name} for ${attrs.name or attrs.pname}"
> -        ) deps;
> +        if all (dep: dep == null || isDerivation dep || isString dep || isPath dep) deps then

I think it should be rebased, not dropped, because using `all` is a happier path and avoids having to handle the index at all unless we really need to. Here's the stats diff for the commit after a rebase:
```json
{
  "attrset": {
    "lookups": "-0.90%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.01%"
  },
  "memory": {
    "envs": "-1.10%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-0.48%",
    "total": "-0.22%"
  },
  "speed": {
    "primops": "-1.2%",
    "functionCalls": "-1.68%",
    "thunksMade": "-0.37%",
    "thunksAvoided": "-1.2%"
  }
}
```
I pushed a rebase - let me know if you disagree.
