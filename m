From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 23:24:42 +0000
Message-ID: <513858.rc3214034655@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3214027906@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3214027906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3214034655
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -775,35 +775,45 @@ let
> [...]
> +              !attrs ? outputs
> +              && !attrs ? outputChecks
> +              && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { })
> +            then
> +              {
> +                out = { };
> +                ${if separateDebugInfo' then "debug" else null} = { };
> +              }

Very small win. Why not.
```json
{
  "attrset": {
    "lookups": null,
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
    "envs": "+0%",
    "list": null,
    "sets": "-0.04%",
    "symbols": "+0.01%",
    "values": "-0.02%",
    "total": "-0.03%"
  },
  "speed": {
    "primops": null,
    "functionCalls": null,
    "thunksMade": "-0.05%",
    "thunksAvoided": null
  }
}
```
