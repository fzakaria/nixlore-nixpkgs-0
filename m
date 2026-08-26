From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc: add loongarch64-linux support
Date: Wed, 26 Aug 2026 09:22:53 +0000
Message-ID: <556678.rc3861339327@nixpkgs.nixlore.dev>
In-Reply-To: <556678.rc3861299936@nixpkgs.nixlore.dev>
References: <556678@nixpkgs.nixlore.dev> <556678.rc3861299936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556678#discussion_r3861339327
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/ghc-9.10-hadrian-Enable-GHCi-on-all-platforms.patch b/pkgs/development/compilers/ghc/ghc-9.10-hadrian-Enable-GHCi-on-all-platforms.patch
> @@ -0,0 +1,42 @@
> [...]
> +-                anyTargetArch [ ArchX86, ArchX86_64, ArchPPC
> +-                              , ArchAArch64, ArchS390X
> +-                              , ArchPPC_64 ELF_V1, ArchPPC_64 ELF_V2
> +-                              , ArchRISCV64 ]
> +-                              <*> isArmTarget
> +-    return $ goodOs && goodArch
> ++    -- Enable GHCi on all platforms
> ++    return True

If we proceed in this way, someone wishing to add a new architecture might have to modify the patch again. So I think removing the condition entirely would be more beneficial?
