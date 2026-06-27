From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 27 Jun 2026 06:07:47 +0000
Message-ID: <534150.rc3485410090@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3485410090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,65 @@
> [...]
>    installPhase = ''
>      runHook preInstall
>  
>      sed -i "s|Icon=.*|Icon=openrocket|g" snap/gui/openrocket.desktop
>      install -Dm644 snap/gui/openrocket.desktop -t $out/share/applications
>      install -Dm644 snap/gui/openrocket.png -t $out/share/icons/hicolor/256x256/apps
> -    install -Dm644 swing/build/jar/OpenRocket.jar -t $out/share/openrocket
> +    install -Dm644 build/libs/OpenRocket-24.12.jar -t $out/share/openrocket

```suggestion
    install -Dm644 build/libs/OpenRocket-${version}.jar -t $out/share/openrocket
```
