From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.reanimate: unbreak
Date: Tue, 06 Jan 2026 08:21:38 +0000
Message-ID: <475922.rc2664076316@nixpkgs.nixlore.dev>
In-Reply-To: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev> <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922#discussion_r2664076316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,7 +2531,81 @@ with haskellLib;
> [...]
> +  }) super.reanimate-svg;
> +
> +  # 2025-12-30: modernize to GHC 9.10.3
> +  reanimate = overrideCabal (drv: {
> +    # patch doesn't work on removing files
> +    prePatch = drv.prePatch or "" + ''
> +      rm -f examples/decompose.hs
> +    '';

I don't understand that part. Why would it not be possible to remove a file via patch?
