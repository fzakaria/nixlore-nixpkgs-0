From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: Improve derivation positioning
Date: Sun, 15 Feb 2026 19:15:35 +0000
Message-ID: <488813.c3905032521@nixpkgs.nixlore.dev>
In-Reply-To: <488813@nixpkgs.nixlore.dev>
References: <488813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488813#issuecomment-3905032521
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect claims that [2fe88c3](https://github.com/NixOS/nixpkgs/commit/2fe88c3f4e5472078d25831c78d6404d893354e8) caused eval failure in `master` on attributes like `cudaPackages.tests.redists-installed`:
> 
> ```
> $ NIXPKGS_ALLOW_BROKEN=1 nix-instantiate -A cudaPackages.tests.redists-installed
> error:
>        … while calling a functor (an attribute set with a '__functor' attribute)
>          at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:334:7:
>           333|     if missingArgs == { } then
>           334|       makeOverridable f allArgs
>              |       ^
>           335|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,
> 
>        … while evaluating a branch condition
>          at /home/slyfox/dev/git/nixpkgs-master/lib/customisation.nix:199:7:
>           198|       in
>           199|       if isAttrs result then
>              |       ^
>           200|         result
> 
>        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
> 
>        error: 'builtins.head' called on an empty list
> ```

Opened https://github.com/NixOS/nixpkgs/pull/490790.
