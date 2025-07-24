From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Haskell updates: Fixing haskellPackages.smh
Date: Thu, 24 Jul 2025 09:57:52 +0000
Message-ID: <427226.rc2228052140@nixpkgs.nixlore.dev>
In-Reply-To: <427226.patch.bbdad73de254@nixpkgs.nixlore.dev>
References: <427226@nixpkgs.nixlore.dev> <427226.patch.bbdad73de254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427226#discussion_r2228052140
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3234,6 +3234,22 @@ with haskellLib;
> [...]
> +  # The test suite does not know how to find the 'smh' binary. (Expects a ./smh executable.)
> +  # Test files are not included in installation tar, so fetch them from GitHub repo.
> +  smh = overrideCabal (drv: {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "DanRyba253";
> +      repo = "smh";
> +      rev = "b791ee558d2a2e5c0eb7653c68f3f8a8ae58a551";
> +      sha256 = "sha256-p4Q4z2iQeO7PqKk1Ou4EVaMZkjIGmEV9PjFfi5Fz+LA=";

Using `overrideSrc` is better. Also you'd need to set a new unstable `version =` with it, when changing the source.
