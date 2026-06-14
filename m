From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sun, 14 Jun 2026 19:38:26 +0000
Message-ID: <520174.rc3410115579@nixpkgs.nixlore.dev>
In-Reply-To: <520174.rc3409894546@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.rc3409894546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3410115579
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -24,7 +27,33 @@ let
>      execFormats
>      ;
>  
> -  abis = mapAttrs (_: abi: removeAttrs abi [ "assertions" ]) lib.systems.parse.abis;
> +  # Copied in from lib.attrsets, but with:
> +  # - the initial isAttrs assertion removed, since this function is only ever

The custom definition of `matchAttrs` here is actually a pretty huge deal. Here's a stats diff from [ed8e1617417f to f9b06f4c7644](https://github.com/NixOS/nixpkgs/compare/f9b06f4c7644..ed8e1617417f) for `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": "+0%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.06%"
  },
  "memoryBytes": {
    "envs": "-0.42%",
    "list": "-1.82%",
    "sets": null,
    "symbols": "+0.01%",
    "values": "-0.16%",
    "total": "-0.09%"
  },
  "speed": {
    "primops": "-7.27%",
    "functionCalls": "-0.75%",
    "thunksMade": "-0.53%",
    "thunksAvoided": "-2.32%"
  }
}
```
And for `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": "+0%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.02%"
  },
  "memoryBytes": {
    "envs": "-0.1%",
    "list": "-0.84%",
    "sets": null,
    "symbols": "+0%",
    "values": "-0.08%",
    "total": "-0.04%"
  },
  "speed": {
    "primops": "-3.02%",
    "functionCalls": "-0.18%",
    "thunksMade": "-0.18%",
    "thunksAvoided": "-0.69%"
  }
}
```
Testing with hyperfine, these commits save about 1.2% evaluation time on `pkgs.hello`. This is backed up by the eval profiler, which shows us spending 15% of time in matchAttrs before the change, and 14% after.

Do note - I have a PR that I'd like to put up after this, which constructs the `lib.platforms` lists using only string logic, making `matchAttrs` less load bearing. With that PR, these commits only save 0.61% primops. I still think it's worth it, especially because that PR is more controversial - but I wanted to put it out there.
