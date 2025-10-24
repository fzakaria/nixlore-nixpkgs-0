From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:51:58 +0000
Message-ID: <445672.rc2461951899@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454423683@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454423683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461951899
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -513,15 +513,25 @@ let
> [...]
> -          # Cross compilation of GHC
> -          haskell.compiler = {
> -            inherit (packagePlatforms pkgs.pkgsCross.aarch64-multiplatform.haskell.compiler)
> -              # Latest GHC we are able to cross-compile. Uses NCG backend.
> -              ghc948
> -              ;
> -          };
> -        };

Well, I was only going to add the 9.12 aarch-multiplatform, but then saw this 9.4 entry claiming "Latest GHC we are able to cross-compile." which is clearly false so I replaced instead
