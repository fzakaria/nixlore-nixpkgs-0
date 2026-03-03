From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 14:23:22 +0000
Message-ID: <472655.rc2878564258@nixpkgs.nixlore.dev>
In-Reply-To: <472655.rc2877923386@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.rc2877923386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2878564258
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -539,25 +551,14 @@ stdenv.mkDerivation (
> [...]
>        postFixup = ''
>          # Don't retain build-time dependencies like gdb.
>          sed '/QMAKE_DEFAULT_.*DIRS/ d' -i $dev/mkspecs/qconfig.pri
>          fixQtModulePaths "''${!outputDev}/mkspecs/modules"
>          fixQtBuiltinPaths "''${!outputDev}" '*.pr?'
>  
>          # Move development tools to $dev
> +        devTools="${lib.concatStringsSep " " devTools}"

`qtbase.nix` uses `stdenv.mkDerivation`, but `qtModule.nix` defines a new builder.

`qtdeclarative`, `qttools`, and `qtxmlpatterns` use `qtModule` as a builder and define their own set of `devTools`, which are passed as args to `qtModule`. In both cases `moveQtDevTools` uses the variable inside bash so we need to set and expand them for the same reason, in both places.

Not all modules have `devTools` so the line in `qtModule.nix` allows for `devTools` not to exist, while `qtbase.nix` is just the one fixed module which definitely has them.
