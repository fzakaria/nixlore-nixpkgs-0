From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{haskell-pgmq, haskell-bee-redis}: provide server dependency of integration tests
Date: Mon, 04 Aug 2025 14:43:39 +0000
Message-ID: <428710.rc2251721901@nixpkgs.nixlore.dev>
In-Reply-To: <428710.patch.3b4faafc4c50@nixpkgs.nixlore.dev>
References: <428710@nixpkgs.nixlore.dev> <428710.patch.3b4faafc4c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428710#discussion_r2251721901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1144,6 +1144,25 @@ builtins.intersectAttrs super {
> [...]
> +    env = drv.env or { } // {
> +      postgresqlEnableTCP = toString true;
> +    };
> +    testToolDepends = drv.testToolDepends or [ ] ++ [
> +      # otherwise .dev gets selected?!
> +      (lib.getBin (pkgs.postgresql.withPackages (ps: [ ps.pgmq ])))
> +      pkgs.postgresqlTestHook
> +    ];

We might want to look into this again, after https://github.com/NixOS/nixpkgs/pull/426704 is merged, which removes that `dev` output from `withPackages`.
