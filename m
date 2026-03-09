From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fixup leftover pixmaps references
Date: Mon, 09 Mar 2026 20:30:28 +0000
Message-ID: <498325.rc2907777933@nixpkgs.nixlore.dev>
In-Reply-To: <498325@nixpkgs.nixlore.dev>
References: <498325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498325#discussion_r2907777933
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
> @@ -98,8 +98,10 @@ buildNpmPackage {
>    '';
>  
>    # Write correct darwin icons to .app contents
> +  # Has to be here for the darwin hook to work
>    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    cp -rf $out/share/pixmaps/* "$out/Applications/${desktopName}.app/Contents/Resources"
> +    cp $src/assets/icons/app/${iconPrefix}.${iconSuffix} $out/Applications/${desktopName}.app/Contents/Resources/${packageName}.${iconSuffix}
> +    cp $src/assets/icons/app/${iconPrefix}Notification.${iconSuffix} $out/Applications/${desktopName}.app/Contents/Resources/${packageName}-notification.${iconSuffix}

```suggestion
    cp $src/assets/icons/app/${iconPrefix}.${iconSuffix} "$out/Applications/${desktopName}.app/Contents/Resources/${packageName}.${iconSuffix}"
    cp $src/assets/icons/app/${iconPrefix}Notification.${iconSuffix} "$out/Applications/${desktopName}.app/Contents/Resources/${packageName}-notification.${iconSuffix}"
```
