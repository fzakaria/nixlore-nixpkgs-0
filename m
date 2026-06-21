From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile: reference executable with full path in desktop file
Date: Sun, 21 Jun 2026 13:34:39 +0000
Message-ID: <533413.rc3448497900@nixpkgs.nixlore.dev>
In-Reply-To: <533413.rc3448262725@nixpkgs.nixlore.dev>
References: <533413@nixpkgs.nixlore.dev> <533413.rc3448262725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533413#discussion_r3448497900
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -205,7 +205,11 @@ buildPythonPackage (finalAttrs: {
>  
>    postInstall = ''
>      install resources/qtile.desktop -Dt $out/share/xsessions
> +    substituteInPlace $out/share/xsessions/qtile.desktop \
> +      --replace-quiet /usr/bin/qtile $out/bin/qtile

The upstream issue seems to justify the usage of full paths. I wasn't strongly against that, mainly I was against a `--replace-quiet`. If you want to replace things now (which seems a bit excessive to me if nothing is broken now), you can use:

``` 
--replace-fail Exec=qtile Exec=''${!outputBin}/bin/qtile
```
