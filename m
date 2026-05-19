From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskellPackages: various jailbreaks for QuickCheck 2.16
Date: Tue, 19 May 2026 21:10:46 +0000
Message-ID: <521243.rc3269649456@nixpkgs.nixlore.dev>
In-Reply-To: <521243.patch.fd7118d37fa5@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev> <521243.patch.fd7118d37fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243#discussion_r3269649456
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1550,6 +1550,10 @@ with haskellLib;
>    # https://github.com/haskellari/binary-instances/pull/34/changes#r3257818178
>    binary-instances = doJailbreak super.binary-instances;
>  
> +  # 2026-05-18: allow QuickCheck 2.16
> +  # https://github.com/haskell/os-string/pull/42
> +  os-string_2_0_10 = doJailbreak super.os-string_2_0_10;

This causes an infinite recursion in `haskell.packages.microhs` between `jailbreak-cabal` and `os-string`. Probably better to fetch the appropriate patch.
