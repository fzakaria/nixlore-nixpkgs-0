From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:23:46 +0000
Message-ID: <571327.rc4208674977@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.1d5b56ecb0d8@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.1d5b56ecb0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208674977
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
> @@ -75,19 +75,20 @@ let
> [...]
> +        feat: info: lib.optionals (unwrapped.hasFeature feat) (info.pythonRuntime or [ ])
>        ) unwrapped.featuresInfo
>      );
> -  pythonEnv = unwrapped.python.withPackages (ps: pythonPkgs);
> +  pythonEnv = unwrapped.python.withPackages (_: pythonPkgs);
> +
> +  qtPackages = map lib.getBin (
> +    [ unwrapped.qt.qtbase ] ++ lib.optionals stdenv.hostPlatform.isLinux [ unwrapped.qt.qtwayland ]

I hope this will pass formatting:
```suggestion:
    [
      unwrapped.qt.qtbase
    ]
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      unwrapped.qt.qtwayland
    ]  
```
