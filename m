From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 23 Nov 2025 08:40:01 +0000
Message-ID: <445672.rc2553880576@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553880576
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -340,7 +340,14 @@ let
>      ]
>      ++ lib.optionals targetPlatform.useAndroidPrebuilt [
>        "*.*.ghc.c.opts += -optc-std=gnu99"
> -    ];
> +    ]
> +    # Force iserv-proxy to load static libraries

```suggestion
    # Inform GHC that we can't load dynamic libraries which forces iserv-proxy to load static libraries
```
