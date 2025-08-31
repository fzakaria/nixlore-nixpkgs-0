From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 01:53:19 +0000
Message-ID: <438728.rc2312184127@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312184127
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +  ...
> +}@args:
> +if args ? extraPackages then
> +  lib.warn
> +    "Overriding television with the 'extraPackages' attribute is deprecated. Please use `television.withPkgs (p: [ p.fd ...])` instead."
> +    television.withPkgs
> +    (_: args.extraPackages)
> +else

This is pretty gross and I can't say I'm a fan

On top of wrapping the whole expression in this conditional, this is [broken recursion](https://github.com/NixOS/nixpkgs/issues/312345) and doesn't pass any other overrides alongside `extraPackages`

I tried playing around with it, but couldn't find a good way to both use `finalAttrs.finalPackage` and make this warning optional...so really I think there's only two alternatives here:

1. Drop this compat layer and make it a constant assertion instead
2. Rework this setup so `television` itself is the wrapper, and split the actual Rust packaging into `television-unwrapped`. This is the approach that `prismlauncher` follows for example, and would also allow us to (mostly) keep the same API for end-users
