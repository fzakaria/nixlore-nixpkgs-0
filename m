From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryubing: general refactor and fixes
Date: Thu, 04 Jun 2026 08:14:11 +0000
Message-ID: <527708.rc3354496765@nixpkgs.nixlore.dev>
In-Reply-To: <527708.patch.b268c7e2cead@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev> <527708.patch.b268c7e2cead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708#discussion_r3354496765
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
> @@ -102,39 +106,33 @@ buildDotnetModule rec {
> [...]
> -      pushd ${src}/distribution/linux
> -
> -      install -D ./Ryujinx.desktop  $out/share/applications/Ryujinx.desktop
> -      install -D ./Ryujinx.sh       $out/bin/Ryujinx.sh
> -      install -D ./mime/Ryujinx.xml $out/share/mime/packages/Ryujinx.xml
> -      install -D ../misc/Logo.svg   $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
> +  # Remove vendored SDL.
> +  preFixup = "rm $out/lib/${pname}/libSDL2.*";

```suggestion
  preFixup = ''
    rm $out/lib/${pname}/libSDL2.*
  '';
```
