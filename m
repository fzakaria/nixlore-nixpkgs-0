From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: add darwin support
Date: Sat, 14 Feb 2026 10:29:53 +0000
Message-ID: <469953.rc2807323504@nixpkgs.nixlore.dev>
In-Reply-To: <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
References: <469953@nixpkgs.nixlore.dev> <469953.patch.78d8b624b558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469953#discussion_r2807323504
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -161,7 +172,17 @@ buildDotnetModule (finalAttrs: {
>  
>    postFixup = ''
>      mv $out/bin/PixiEditor.Desktop $out/bin/pixieditor
> -  '';
> +  ''
> +  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications/PixiEditor.app/Contents/MacOS

This should be part of the install phase, not the fixup phase. Also, have you tried using `makeDarwinBundle` instead to reuse the `desktopItem` that is already defined for this package? Then we don't need to vendor a `Info.plist` either.
