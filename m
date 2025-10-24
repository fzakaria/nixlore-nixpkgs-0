From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 24 Oct 2025 20:54:14 +0000
Message-ID: <445672.rc2461957187@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2454455600@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2454455600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2461957187
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,81 @@
> [...]
> +
> +    hasBuiltinTH = stdenv.hostPlatform.isGhcjs;
> +
> +    canProxyTH =
> +      pname:
> +      lib.versionAtLeast ghc.version "9.6"
> +      && stdenv.hostPlatform.emulatorAvailable buildPackages
> +      && !(crossSupport.iservProxyDependency pname);

`iservProxyDependency` is now gone
