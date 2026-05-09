From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 21:11:55 +0000
Message-ID: <513858.rc3213897689@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213734640@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213734640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213897689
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

Good idea. I tried a simple approach, but it ended up causing rebuilds, since the current structure leads to most derivations getting:
```nix
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
trace: { out = { }; }
```
So I added a commit special-casing the happy case. Nice diff for firefox (diff was smaller for git, only -0.9% primops).
```json
{
  "attrset": {
    "lookups": "-0.23%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memory": {
    "envs": "-0.45%",
    "list": "-0.41%",
    "sets": "-0.07%",
    "symbols": null,
    "values": "-0.37%",
    "total": "-0.18%"
  },
  "speed": {
    "primops": "-1.65%",
    "functionCalls": "-0.53%",
    "thunksMade": "-0.64%",
    "thunksAvoided": "-0.57%"
  }
}
```
