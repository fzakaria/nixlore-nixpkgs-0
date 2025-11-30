From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 15:33:27 +0000
Message-ID: <461756.rc2573951900@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2573937339@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2573937339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2573951900
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -110,27 +108,25 @@ let
> [...]
> -          else
> +          #TODO: Remove at 26.11
> +          if requiredNimVersion == 2 then
> +            lib.warn "warning: requiredNimVersion is deprecated and will be removed in a future release; please update your package to remove this."
> +          else if requiredNimVersion then
>              throw "requiredNimVersion ${toString requiredNimVersion} is not valid"
> +          else
> +            { }

That will basically be dead code because we won't use that information. That should not be added back in.

We are trying to warn when a user manually passed `requiredNimVersion` in - which means we need to use the `@`-pattern (`args` or whatever we decide to call it), then access `args.requiredNimVersion`; we cannot access `requiredNimVersion` directly for any of these checks.

https://nix.dev/manual/nix/2.32/language/syntax#functions
> An `@`-pattern provides a means of referring to the whole value being matched:
> 
> ```
> args@{ x, y, z, ... }: z + y + x + args.a
> ```
> 
> but can also be written as:
> 
> ```
> { x, y, z, ... } @ args: z + y + x + args.a
> ```
> 
> Here `args` is bound to the argument _as passed_,

I don't see what benefit there is to also providing it as an explicit function arg.
