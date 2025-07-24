From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Haskell updates: Fixing haskellPackages.smh
Date: Thu, 24 Jul 2025 09:53:08 +0000
Message-ID: <427226.rc2228040737@nixpkgs.nixlore.dev>
In-Reply-To: <427226.patch.bbdad73de254@nixpkgs.nixlore.dev>
References: <427226@nixpkgs.nixlore.dev> <427226.patch.bbdad73de254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427226#discussion_r2228040737
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3234,6 +3234,22 @@ with haskellLib;
> [...]
> +  smh = overrideCabal (drv: {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "DanRyba253";
> +      repo = "smh";
> +      rev = "b791ee558d2a2e5c0eb7653c68f3f8a8ae58a551";
> +      sha256 = "sha256-p4Q4z2iQeO7PqKk1Ou4EVaMZkjIGmEV9PjFfi5Fz+LA=";
> +    };
> +    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.which ];

I can't find any use of `which` in the upstream repo. Are you sure this is needed?
