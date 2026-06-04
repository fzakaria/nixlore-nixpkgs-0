From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ryubing: general refactor and fixes
Date: Thu, 04 Jun 2026 08:15:41 +0000
Message-ID: <527708.rc3354506072@nixpkgs.nixlore.dev>
In-Reply-To: <527708.patch.b268c7e2cead@nixpkgs.nixlore.dev>
References: <527708@nixpkgs.nixlore.dev> <527708.patch.b268c7e2cead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527708#discussion_r3354506072
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
> @@ -102,39 +106,33 @@ buildDotnetModule rec {
> [...]
> +  preFixup = "rm $out/lib/${pname}/libSDL2.*";
>  
> -      popd
> -    ''}
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    install -D distribution/linux/Ryujinx.desktop  $out/share/applications/Ryujinx.desktop
> +    install -D distribution/linux/mime/Ryujinx.xml $out/share/mime/packages/Ryujinx.xml
> +    install -D distribution/misc/Logo.svg   $out/share/icons/hicolor/scalable/apps/Ryujinx.svg

Mixed spacing

Either consistent 1 space each

```suggestion
    install -D distribution/linux/Ryujinx.desktop $out/share/applications/Ryujinx.desktop
    install -D distribution/linux/mime/Ryujinx.xml $out/share/mime/packages/Ryujinx.xml
    install -D distribution/misc/Logo.svg $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
```

Or aligned
```suggestion
    install -D distribution/linux/Ryujinx.desktop  $out/share/applications/Ryujinx.desktop
    install -D distribution/linux/mime/Ryujinx.xml $out/share/mime/packages/Ryujinx.xml
    install -D distribution/misc/Logo.svg          $out/share/icons/hicolor/scalable/apps/Ryujinx.svg
```
