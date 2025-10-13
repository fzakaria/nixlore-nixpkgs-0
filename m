From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Mon, 13 Oct 2025 15:08:28 +0000
Message-ID: <444249.rc2426624094@nixpkgs.nixlore.dev>
In-Reply-To: <444249.patch.5df6c9a28f1d@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.patch.5df6c9a28f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2426624094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -114,15 +114,6 @@ in
> [...]
> -        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc967 else bb.packages.ghc984Binary;
> -        inherit (buildPackages.python3Packages) sphinx;
> -        # Need to use apple's patched xattr until
> -        # https://github.com/xattr/xattr/issues/44 and
> -        # https://github.com/xattr/xattr/issues/55 are solved.
> -        inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
> -        inherit buildTargetLlvmPackages llvmPackages;
> -      };

This is dropped after the commit that breaks its bootstrap. For bisectability, it would be better to put the drop first.
