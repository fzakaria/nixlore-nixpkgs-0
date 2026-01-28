From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Wed, 28 Jan 2026 10:40:55 +0000
Message-ID: <479902.rc2736026821@nixpkgs.nixlore.dev>
In-Reply-To: <479902.patch.2accbad1227c@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.patch.2accbad1227c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2736026821
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-windows.nix b/pkgs/development/haskell-modules/configuration-windows.nix
> @@ -8,11 +8,19 @@ with haskellLib;
> [...]
>    # cabal2nix doesn't properly add dependencies conditional on os(windows)
> -  network =
> -    if pkgs.stdenv.hostPlatform.isWindows then
> -      addBuildDepends [ self.temporary ] super.network
> -    else
> -      super.network;
> +  http-client = addBuildDepends [ self.safe ] super.http-client;
> +  unix-time = addBuildDepends [ pkgs.windows.pthreads ] super.unix-time;

Are these two in the right commit? The commit message only mentions `network`.
