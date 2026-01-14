From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Wed, 14 Jan 2026 17:54:43 +0000
Message-ID: <479902.rc2691470613@nixpkgs.nixlore.dev>
In-Reply-To: <479902.patch.18b7ec148d76@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.patch.18b7ec148d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2691470613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -38,7 +38,9 @@ let
>                enableExecutableProfiling = enableProfiling;
>              };
>              buildProxy = lib.getExe' iserv-proxy.build "iserv-proxy";
> -            hostProxy = lib.getExe' (overrides iserv-proxy.host) "iserv-proxy-interpreter";
> +            hostProxy = lib.getExe' (overrides iserv-proxy.host) (
> +              "iserv-proxy-interpreter" + lib.optionalString stdenv.hostPlatform.isWindows ".exe"

I believe using `stdenv.hostPlatform.extensions.executable` is better.
