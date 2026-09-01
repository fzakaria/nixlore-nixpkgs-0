From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Tue, 01 Sep 2026 10:28:03 +0000
Message-ID: <558615.rc3903177489@nixpkgs.nixlore.dev>
In-Reply-To: <558615.rc3902463170@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev> <558615.rc3902463170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#discussion_r3903177489
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -96,6 +96,25 @@ with haskellLib;
>    primitive = doJailbreak (dontCheck super.primitive); # base <4.22 and a lot of dependencies on packages not yet working.
>    splitmix = doJailbreak super.splitmix; # base <4.22
> 
> +  Cabal_3_14_2_0 =
> +    overrideCabal
> +      (drv: {
> +        # avoid the GHC profiling compiler panic: GHC.StgToCmm.Env: variable not found
> +        enableLibraryProfiling = false;

As I said, this was done as part of a bigger effort to make `haskell-language-server` buildable on `ghc914`. Since these changes are not enough to do that, would you be willing to accept this workaround[^1] if I could fix the remaining issues and able to build hls on 9.14.1?

[^1]: temporarily until 9.14.2 is released
