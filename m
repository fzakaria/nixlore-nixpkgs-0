From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: prepare for enabling strictDeps
Date: Thu, 23 Apr 2026 10:00:33 +0000
Message-ID: <511229.rc3129937786@nixpkgs.nixlore.dev>
In-Reply-To: <511229.rc3109340140@nixpkgs.nixlore.dev>
References: <511229@nixpkgs.nixlore.dev> <511229.rc3109340140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511229#discussion_r3129937786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1006,9 +1020,7 @@ builtins.intersectAttrs super {
>    # loc and loc-test depend on each other for testing. Break that infinite cycle:
>    loc-test = super.loc-test.override { loc = dontCheck self.loc; };
>  
> -  smtlib-backends-process = overrideCabal (drv: {
> -    testSystemDepends = (drv.testSystemDepends or [ ]) ++ [ pkgs.z3 ];
> -  }) super.smtlib-backends-process;
> +  smtlib-backends-process = addTestToolDepend pkgs.buildPackages.z3 super.smtlib-backends-process;

Hm so `checkInputs` are not put into `PATH`, but `checkNativeInputs` are put into PATH. Seems wrong, since there may be a genuine difference e.g. if you need a compiler to build a test case (build->host) which also executes a compiler (host->target).

I don't really see why they aren't in PATH since if they can't go there, we can't execute the test suite anyways. Maybe should have a closer look at the builder and stdenv, but I suppose we can leave this with a TODO comment maybe.
