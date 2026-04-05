From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Sun, 05 Apr 2026 16:25:22 +0000
Message-ID: <500152.rc3037059651@nixpkgs.nixlore.dev>
In-Reply-To: <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r3037059651
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace-warn 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U' \
> +      --replace-warn 'Exec=AppRun' 'Exec=${pname}'
> +
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png \
> +      $out/share/icons/hicolor/512x512/apps/${pname}.png
> +  '';
> +
> +  passthru.updateScript = writeScript "update-mapillary-desktop-uploader" ''

It's better to move it to update.sh file
