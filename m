From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Sun, 26 Oct 2025 17:44:33 +0000
Message-ID: <453948.rc2463938397@nixpkgs.nixlore.dev>
In-Reply-To: <453948.rc2455738507@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.rc2455738507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2463938397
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

Putting as draft for the moment. I am currently looking into a way to make this case better to solve here - it's really unsatisfactory, that we can't override `stdenv` for these packages afterwards anymore.
