From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: various jailbreaks for QuickCheck 2.16
Date: Mon, 18 May 2026 09:46:32 +0000
Message-ID: <521243.rc3257891175@nixpkgs.nixlore.dev>
In-Reply-To: <521243.patch.fd7118d37fa5@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev> <521243.patch.fd7118d37fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243#discussion_r3257891175
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1040,9 +1040,6 @@ with haskellLib;
>    # This packages compiles 4+ hours on a fast machine. That's just unreasonable.
>    CHXHtml = dontDistribute super.CHXHtml;
> 
> -  # Avoid "QuickCheck >=2.3 && <2.10" dependency we cannot fulfill in lts-11.x.
> -  test-framework = dontCheck super.test-framework;
> -

I did not actually verify this change, yet, but the package description allows QuickCheck < 3 by now. It rebuilds all of GHC, so I might as well let hydra do it...
