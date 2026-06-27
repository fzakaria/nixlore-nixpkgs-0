From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 27 Jun 2026 06:07:39 +0000
Message-ID: <534150.rc3485409709@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3485409709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,65 @@
> [...]
>      install -Dm644 snap/gui/openrocket.png -t $out/share/icons/hicolor/256x256/apps
> -    install -Dm644 swing/build/jar/OpenRocket.jar -t $out/share/openrocket
> +    install -Dm644 build/libs/OpenRocket-24.12.jar -t $out/share/openrocket
>  
> -    makeWrapper ${jdk}/bin/java $out/bin/openrocket \
> -        --add-flags "-jar $out/share/openrocket/OpenRocket.jar"
> +    makeWrapper ${lib.getExe jdk17} $out/bin/openrocket \
> +        --add-flags "-jar $out/share/openrocket/OpenRocket-24.12.jar"

```suggestion
        --add-flags "-jar $out/share/openrocket/OpenRocket-${version}.jar"
```
