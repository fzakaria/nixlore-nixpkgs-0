From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Wed, 03 Dec 2025 19:45:35 +0000
Message-ID: <467550.rc2586399245@nixpkgs.nixlore.dev>
In-Reply-To: <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
References: <467550@nixpkgs.nixlore.dev> <467550.patch.75bdc641bc38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550#discussion_r2586399245
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3032,6 +3032,13 @@ with haskellLib;
> [...]
>    ] (doJailbreak super.http2-client);
>  
> +  # Needs tls >= 2.1.10
> +  http2-tls = super.http2-tls.override { tls = self.tls_2_1_12; };
> +
> +  # Relax http2 version bound (5.3.9 -> 5.3.10)
> +  # Tests fail with duplicate IsLabel instance error
> +  grapesy = dontCheck (doJailbreak super.grapesy);

Given that upstream has a very explicit bound for this, including a comment about tests... we should probably *not* just jailbreak and disable tests.

https://github.com/well-typed/grapesy/blob/4ce0c73ba1bb3c0d48efbed98a39201cd1ba2712/grapesy/grapesy.cabal#L177-L181

Can you create an upstream issue / PR first? Maybe see how to fix the tests?
