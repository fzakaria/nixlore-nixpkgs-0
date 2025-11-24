From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 24 Nov 2025 21:24:31 +0000
Message-ID: <445672.rc2557765839@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2553887032@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2553887032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2557765839
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -10,12 +10,65 @@
> [...]
> +      lib.versionAtLeast ghc.version "9.6" && stdenv.hostPlatform.emulatorAvailable buildPackages;
> +
> +    # Many suites use Template Haskell for test discovery, including QuickCheck
> +    canCheck = hasBuiltinTH || canProxyTH;
> +
> +    iservWrapper =
> +      let
> +        buildProxy = iserv-proxy.build + "/bin/iserv-proxy";

Done
