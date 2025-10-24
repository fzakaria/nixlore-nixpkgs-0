From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Fri, 24 Oct 2025 08:10:23 +0000
Message-ID: <453948.rc2459259246@nixpkgs.nixlore.dev>
In-Reply-To: <453948.rc2455738507@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.rc2455738507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2459259246
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -6,7 +6,13 @@
> [...]
>    gitUpdater,
> -}:
> +  darwin,
> +}@args:
> +
> +let
> +  # atf is a dependency of libiconv. Avoid an infinite recursion with `pkgsStatic` by using a bootstrap stdenv.
> +  stdenv = if args.stdenv.hostPlatform.isDarwin then darwin.bootstrapStdenv else args.stdenv;

I see, that would explain me failing to do it.

We could introduce a `withStdenv ? if ...` argument to allow overriding.
