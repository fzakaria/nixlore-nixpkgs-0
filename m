From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Thu, 12 Nov 2026 19:16:45 +0000
Message-ID: <586838.rc4555175534@nixpkgs.nixlore.dev>
In-Reply-To: <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4555175534
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,152 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
>      mkdir -p "$out/share/icons/hicolor/64x64/apps"
> -    ${lib.getBin unzip}/bin/unzip -p ${src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
> -    cp -r ${desktopItem}/share/applications $out/share
> +    ${lib.getBin unzip}/bin/unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"

```suggestion
    unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
```

It's already in `$PATH` from `nativeBuildInputs`
