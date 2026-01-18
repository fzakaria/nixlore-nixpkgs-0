From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: fix some pkgsCross.ucrt64 packages
Date: Sun, 18 Jan 2026 00:28:42 +0000
Message-ID: <481185.rc2701888859@nixpkgs.nixlore.dev>
In-Reply-To: <481185.patch.531aa6ec70ac@nixpkgs.nixlore.dev>
References: <481185@nixpkgs.nixlore.dev> <481185.patch.531aa6ec70ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481185#discussion_r2701888859
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -281,7 +281,7 @@ with haskellLib;
>      # vector-0.13.2.0 has a doctest < 0.24 constraint
>      jailbreak = true;
>      # inspection-testing doesn't work on all archs & ABIs
> -    doCheck = !self.inspection-testing.meta.broken;

This ended up overriding `doCheck` default value, which was probably not the intention. 
In particular it would enable the test suite for `vector` even under cross, which fails to build if there's no TH support for the target
