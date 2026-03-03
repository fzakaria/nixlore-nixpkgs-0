From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5.qtbase: prepare for structuredAttrs
Date: Tue, 03 Mar 2026 12:15:26 +0000
Message-ID: <472655.rc2877923386@nixpkgs.nixlore.dev>
In-Reply-To: <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
References: <472655@nixpkgs.nixlore.dev> <472655.patch.a200cf1dac3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472655#discussion_r2877923386
X-GitHub-Login: doronbehar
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

So why do you need to set `devTools` both here and in `qtModule.nix`?
