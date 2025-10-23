From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Thu, 23 Oct 2025 23:48:22 +0000
Message-ID: <453948.rc2457977924@nixpkgs.nixlore.dev>
In-Reply-To: <453948.rc2455738507@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.rc2455738507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2457977924
X-GitHub-Login: reckenrode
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

It can’t be in the bootstrap because then `pkgsStatic` will have an infinite recursion. To make things behave the same between native and cross, the “overrides” have to be in the package definitions not in the bootstrap overlay.
