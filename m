From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/services: fix reload/readiness bugs and add compliance coverage
Date: Fri, 17 Jul 2026 17:45:50 +0000
Message-ID: <540857.rc3605088376@nixpkgs.nixlore.dev>
In-Reply-To: <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
References: <540857@nixpkgs.nixlore.dev> <540857.patch.ae9994806ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540857#discussion_r3605088376
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -90,6 +95,50 @@ let
> [...]
>        };
>  
> +      # The reload-conflict assertion must not fire (its `assertion` must hold) for a
> +      # service that sets only reloadSignal (guards the inverted-assertion fix, and the
> +      # priority-aware conflict detection: reloadSignal derives reloadCommand internally,
> +      # which must not be mistaken for a user-set conflict).
> +      testNoReloadConflict = {
> +        expr = builtins.any (

Nit (completely inconsequential for this function)
- https://github.com/NixOS/nix/pull/16156


```suggestion
        expr = lib.any (
```
