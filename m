From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dataframe: unpin from 0.3.3.6
Date: Mon, 01 Jun 2026 17:39:38 +0000
Message-ID: <526717.rc3336051198@nixpkgs.nixlore.dev>
In-Reply-To: <526717.patch.4b9529d4909e@nixpkgs.nixlore.dev>
References: <526717@nixpkgs.nixlore.dev> <526717.patch.4b9529d4909e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526717#discussion_r3336051198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1777,6 +1777,10 @@ with haskellLib;
>    # https://github.com/obsidiansystems/database-id/issues/1
>    database-id-class = doJailbreak super.database-id-class;
> 
> +  # Too strict version bounds (<0.4) on network-run
> +  # https://github.com/abhinav/pinch/pull/72
> +  pinch = doJailbreak super.pinch;

Since the PR is merged already, let's add a `warnAfterVersion`, because surely when there is a new version, this will be part of it.
