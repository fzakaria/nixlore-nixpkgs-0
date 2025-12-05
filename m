From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Fri, 05 Dec 2025 16:57:56 +0000
Message-ID: <467550.rc2593347841@nixpkgs.nixlore.dev>
In-Reply-To: <467550.rc2588583127@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.rc2588583127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2593347841
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,19 @@ with haskellLib;
> [...]
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };
> +
> +  # Relax http2 version bound (5.3.9 -> 5.3.10)
> +  # Tests fail with duplicate IsLabel instance error
> +  # Doesn't compile on darwin
> +  grapesy =

This is still unaddressed. `grapesy` is still marked as broken, so when I try to build it, eval fails.

Did you run `regenerate-hackage-packages.sh` without the `--fast` option to get to transitive broken packages, too?

If you did, then maybe there is another dependency of it still marked as broken.
