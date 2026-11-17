From: "galabovaa" <galabovaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] highs: 1.14.0 -> 1.16.0
Date: Tue, 17 Nov 2026 17:31:20 +0000
Message-ID: <588814.rc4603338155@nixpkgs.nixlore.dev>
In-Reply-To: <588814.rc4589707113@nixpkgs.nixlore.dev>
References: <588814@nixpkgs.nixlore.dev> <588814.rc4589707113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588814#discussion_r4603338155
X-GitHub-Login: galabovaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -405,6 +405,12 @@ with haskellLib;
>    # There are numerical tests on random data, that may fail occasionally
>    lapack = dontCheck super.lapack;
>  
> +  # HiGHS >= 1.16 makes Highs_getSolution and Highs_getBasis return kError
> +  # when there is no solution or basis, which made solving e.g. an infeasible
> +  # model throw. Return Nothing instead, and always for infeasible models,
> +  # since whether HiGHS keeps an infeasible point depends on the solver path.
> +  highs-lp = appendPatch ./patches/highs-lp-highs-1.16.patch super.highs-lp;

Reported upstream by email to the maintainer (Henning Thielemann) today, with this patch attached. highs-lp has no public issue tracker, so there’s no link to add. I’ll drop the patch once a fixed release lands on Hackage.
