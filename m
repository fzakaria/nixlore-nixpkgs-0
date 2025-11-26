From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Wed, 26 Nov 2025 16:47:42 +0000
Message-ID: <465171.rc2565730333@nixpkgs.nixlore.dev>
In-Reply-To: <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.patch.0e3b99e22e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2565730333
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
> @@ -62,65 +120,70 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    install -Dm444 assets/img/icon@8x.png $out/share/icons/hicolor/256x256/apps/hmcl.png
> +  ''
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    install -Dm444 assets/img/icon-mac.png $out/share/icons/hicolor/512x512/apps/hmcl.png
> +  ''
> +  + ''
>      runHook postInstall
>    '';

```suggestion
  '';
    
  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    convertDesktopFile $out/share/applications/HMCL.desktop
  '';
```
The desktop file is generated in the `installPhase`, and `desktopToDarwinBundle` runs as well. So we need to manually run it again after installPhase.
