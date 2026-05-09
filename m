From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 23:15:20 +0000
Message-ID: <513858.rc3214026580@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213734640@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213734640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3214026580
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -784,10 +784,14 @@ let
> [...]
> +                    raw =
> +                      if attrs ? outputChecks.${name} then
> +                        zipAttrsWith (_: concatLists) [
> +                          attrsOutputChecksFiltered
> +                          (makeOutputChecks attrs.outputChecks.${name})
> +                        ]
> +                      else
> +                        attrsOutputChecksFiltered;

Removing the `zipAttrsWith` avoidance makes firefox a little worse:
```json
{
  "attrset": {
    "lookups": "+0.03%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": "+0.11%"
  },
  "parser": {
    "expressions": "-0%"
  },
  "memory": {
    "envs": "+0.02%",
    "list": "+0.11%",
    "sets": "+0.01%",
    "symbols": null,
    "values": "+0.03%",
    "total": "+0.02%"
  },
  "speed": {
    "primops": "+0.05%",
    "functionCalls": "+0.03%",
    "thunksMade": "+0.04%",
    "thunksAvoided": "+0.01%"
  }
}
```
Just pushed the fixed version with the separateDebugInfo' check.
