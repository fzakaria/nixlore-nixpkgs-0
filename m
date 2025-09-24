From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Wed, 24 Sep 2025 00:41:10 +0000
Message-ID: <445672.rc2373766345@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2373766345
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -277,6 +280,50 @@ let
>      END { print "" }
>    '';
>  
> +  hostTH = {
> +    enable =
> +      isCross
> +      && (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)

Haven't yet tested anything other than `x86_64-linux -> aarch64-linux` so I'm reluctant to enable this by default.
At least on current `pkgsCross.ucrt64`, non-TH libraries can built, but enabling host TH should be a regression since [executables don't build yet](https://github.com/NixOS/nixpkgs/pull/357744/) meaning we wouldn't even get `iserv-proxy` working, which breaks all builds after since cabal2nix can't know which ones need TH
