From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Wed, 29 Apr 2026 10:11:40 +0000
Message-ID: <513858.rc3160156235@nixpkgs.nixlore.dev>
In-Reply-To: <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.patch.152d862bb082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3160156235
X-GitHub-Login: adisbladis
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

Not sure how worthwhile these are.
The performance difference should be essentially 0 between
```nix
map (x: x) myList
```
and
```nix
if myList == [] then [] else map (x: x) myList
```
& the explicit `if l == []` checks hurt readability.
