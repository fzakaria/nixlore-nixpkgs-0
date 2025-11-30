From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 30 Nov 2025 12:03:11 +0000
Message-ID: <445672.rc2573614703@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2573614703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -340,7 +340,14 @@ let
> [...]
> -    ];
> +    ]
> +    # Inform GHC that we can't load dynamic libraries which forces iserv-proxy to load static libraries
> +    ++
> +      lib.optionals
> +        (targetPlatform.isAndroid || (targetPlatform.isMusl && hostPlatform != targetPlatform))
> +        [
> +          "*.ghc.cabal.configure.opts += --flags=-dynamic-system-linker"

The condition here is wrong, according to my experiments. Cross with musl works fine, but once we do `isStatic` it doesn't. Quite obviously.

I'm not sure whether we should just check `isStatic` - or whether we should actually check `enableShared`, which includes `isStatic` and more.

Given that the error message for android is:

```
qemu-aarch64: Could not open '/system/bin/linker64': No such file or directory
```

... I wonder whether we should actually add the `isAndroid` condition to `enableShared` to begin with?
