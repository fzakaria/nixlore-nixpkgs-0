From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: install MIME type definitions
Date: Mon, 03 Aug 2026 07:57:30 +0000
Message-ID: <548579.rc3702207415@nixpkgs.nixlore.dev>
In-Reply-To: <548579.patch.3ed31dd75375@nixpkgs.nixlore.dev>
References: <548579@nixpkgs.nixlore.dev> <548579.patch.3ed31dd75375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548579#discussion_r3702207415
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -202,6 +202,10 @@ stdenv.mkDerivation rec {
>      "-DGRASS_PREFIX${gmajor}=${grass}/grass${gmajor}${gminor}"
>    );
>  
> +  postInstall = ''
> +    install -Dm644 -t "$out/share/mime/packages" "$src/debian/qgis.xml"

Isn't it more intuitive to write is like this ?


```suggestion
    install -Dm644 "$src/debian/qgis.xml" "$out/share/mime/packages"
```
