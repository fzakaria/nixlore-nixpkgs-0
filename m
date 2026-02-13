From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: refactor meta section, hardcode pname, switch to finalAttrs
Date: Fri, 13 Feb 2026 23:51:41 +0000
Message-ID: <442924.rc2806552025@nixpkgs.nixlore.dev>
In-Reply-To: <442924.patch.1aecdfd45c1d@nixpkgs.nixlore.dev>
References: <442924@nixpkgs.nixlore.dev> <442924.patch.1aecdfd45c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442924#discussion_r2806552025
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
> @@ -22,12 +22,12 @@ appimageTools.wrapType2 {
> [...]
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
>  
> -    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
> -    substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    install -m 444 -D ${appimageContents}/altair.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/altair.desktop \
> +      --replace 'Exec=AppRun' 'Exec=altair'

Because you did this kind of change in this PR:
```suggestion
      --replace-fail 'Exec=AppRun' 'Exec=altair'
```
