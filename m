From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot: Add info output + add myself as maintainer
Date: Thu, 10 Dec 2026 11:35:57 +0000
Message-ID: <487343.rc4871645905@nixpkgs.nixlore.dev>
In-Reply-To: <487343.patch.a9f17504cd56@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev> <487343.patch.a9f17504cd56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343#discussion_r4871645905
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
> @@ -121,12 +128,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  installTargets = [
> +    "install"
> +    "install-info"


When cross-compiling (`!stdenv.buildPlatform.canExecute stdenv.hostPlatform`), the package sets:

```nix
makeFlags = [ "-C src" ];
```

However, `stdenv`'s `installPhase` also passes `makeFlags` to `make`. As a result, the install command becomes:

```sh
make -C src install install-info
```

`src/Makefile` has an empty `install-info-am` target and never touches `$(infodir)` (`$info/share/info`), so `$info` is never created. Because Nix requires every path declared in `outputs` to exist at the end of the build, cross-compilation fails with an error like:

```text
error: builder for '...-gnuplot-6.0.6.drv' failed to produce output path for output 'info' at '...-gnuplot-6.0.6-info'
```

### Suggested fix

Only build/install the info documentation (and pull in Emacs) when not cross-compiling:

```nix
nativeBuildInputs = [
  makeWrapper
  pkg-config
  texinfo
]
++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
  emacs-nox
]
++ lib.optionals withQt [
  qt5.qttools
  qt5.wrapQtAppsHook
];

installTargets = [
  "install"
]
++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
  "install-info"
];

# Ensure the declared `info` output directory exists when docs are skipped:
preFixup = ''
  mkdir -p "$info/share/info"
'';
```
