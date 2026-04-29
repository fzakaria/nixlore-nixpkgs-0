From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Wed, 29 Apr 2026 12:37:05 +0000
Message-ID: <513858.rc3161001341@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3160156235@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3160156235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3161001341
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -466,24 +466,44 @@ let
> [...]
> -        hostTargetOutputs = map (drv: getDev drv.__spliced.hostTarget or drv) (
> -          checkDependencyList "buildInputs" buildInputs'
> -        );
> -        targetTargetOutputs = map (drv: getDev drv.__spliced.targetTarget or drv) (
> -          checkDependencyList "depsTargetTarget" depsTargetTarget
> -        );
> +        buildBuildOutputs =
> +          if depsBuildBuild == [ ] then

I think it's more significant than it appears, because it's not just `map` being saved - it's also the `all` in `checkDependencyList` - so two primops, not one. This is the stats diff for this commit on `pkgs.git`:
```jq
{
  "attrset": {
    "lookups": "-0%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.03%"
  },
  "memory": {
    "envs": "-8.48%",
    "list": null,
    "sets": null,
    "symbols": null,
    "values": "-3.93%",
    "total": "-1.84%"
  },
  "speed": {
    "primops": "-14.66%",
    "functionCalls": "-12.32%",
    "thunksMade": "-8.08%",
    "thunksAvoided": "-8.46%"
  }
}
```
