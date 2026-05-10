From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.modules: small optimizations
Date: Sun, 10 May 2026 21:35:06 +0000
Message-ID: <517881.rc3215563486@nixpkgs.nixlore.dev>
In-Reply-To: <517881.rc3214568128@nixpkgs.nixlore.dev>
References: <517881@nixpkgs.nixlore.dev> <517881.rc3214568128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517881#discussion_r3215563486
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1509,23 +1508,21 @@ let
> [...]
> -              }
> -            )) (pushDownProperties value)
> -          ) opt.definitionsWithLocations
> -        )
> +      defsByAttr = concatLists (
> +        concatMap (
> +          { value, ... }@def:
> +          map (mapAttrsToList (

Stats seem to actually be worse with `concatMap` - not totally sure why.
```json
{
  "attrset": {
    "lookups": 4,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": -1
  },
  "parser": {
    "expressions": -2
  },
  "memory": {
    "envs": 480,
    "list": 16,
    "sets": 0,
    "symbols": 0,
    "values": 400,
    "total": 896
  },
  "speed": {
    "primops": 29,
    "functionCalls": 20,
    "thunksMade": 27,
    "thunksAvoided": 52
  }
}
```
