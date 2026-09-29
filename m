From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf: 2.14.3 -> 3.1.0
Date: Tue, 29 Sep 2026 16:44:12 +0000
Message-ID: <568090.c5894593446@nixpkgs.nixlore.dev>
In-Reply-To: <568090@nixpkgs.nixlore.dev>
References: <568090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568090#issuecomment-5894593446
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   error:
>          … in the condition of the assert statement
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/lib/customisation.nix:417:13:
>             416|           drvPath =
>             417|             assert condition;
>                |             ^
>             418|             drv.drvPath;
>   
>          … while evaluating the attribute 'handled'
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/stdenv/generic/check-meta.nix:683:9:
>             682|         valid = "no";
>             683|         handled = handle {
>                |         ^
>             684|           inherit attrs meta;
>   
>          … from call site
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/stdenv/generic/check-meta.nix:683:19:
>             682|         valid = "no";
>             683|         handled = handle {
>                |                   ^
>             684|           inherit attrs meta;
>   
>          … while calling 'handle'
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/stdenv/generic/check-meta.nix:620:5:
>             619|   handle =
>             620|     {
>                |     ^
>             621|       attrs,
>   
>          … while calling the 'seq' builtin
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/stdenv/generic/check-meta.nix:654:5:
>             653|     # Give all warnings first, then error if any
>             654|     seq (foldl' giveWarning null warnings) withError;
>                |     ^
>             655|
>   
>          … while calling the 'throw' builtin
>            at /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/stdenv/generic/check-meta.nix:642:13:
>             641|           else
>             642|             throw msg;
>                |             ^
>             643|
>   
>          error: Refusing to evaluate package 'stirling-pdf-3.0.1' in /home/runner/work/nixpkgs-review-gha/nixpkgs-review-gha/nixpkgs/pkgs/by-name/st/stirling-pdf/package.nix:201 because it has an unfree license (‘mit unfree’)
>          a) To temporarily allow unfree packages, you can use an environment variable
>             for a single invocation of the nix tools.
>   
>               $ export NIXPKGS_ALLOW_UNFREE=1
>   
>             Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
>                   then pass `--impure` in order to allow use of environment variables.
>   
>          b) For `nixos-rebuild` you can set
>            { nixpkgs.config.allowUnfree = true; }
>          in configuration.nix to override this.
>   
>          Alternatively you can configure a predicate to allow specific packages:
>            { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
>                "stirling-pdf"
>              ];
>            }
>   
>          c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>            { allowUnfree = true; }
>          to ~/.config/nixpkgs/config.nix.
> ```
> 
> Could you please take a look?

The error message literally tells you how to resolve it in three different ways
