From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Wed, 24 Jun 2026 22:32:52 +0000
Message-ID: <533770.rc3470700980@nixpkgs.nixlore.dev>
In-Reply-To: <533770.rc3470437622@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.rc3470437622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r3470700980
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -372,10 +372,104 @@ rec {
> [...]
> +      strict = derivationStrict drvAttrs;
> +      commonAttrs =
> +        drvAttrs
> +        // (
> +          if !drvAttrs ? outputs || outputs == defaultOutputs then
> +            {
> +              out = mkOutput "out";
> +            }

`getOutput` does use `outputSpecified` like this:
```nix
  getOutput =
    output: pkg:
    if !pkg ? outputSpecified || !pkg.outputSpecified then pkg.${output} or pkg.out or pkg else pkg;
```
Although if it's a single output, it shouldn't matter. If we add a new output, won't the `overrideAttrs` result in a new call to this function, thereby making it fine?
