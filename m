From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inav-configurator: 5.1.0 -> 9.0.0
Date: Fri, 23 Jan 2026 13:04:29 +0000
Message-ID: <482805.rc2721118612@nixpkgs.nixlore.dev>
In-Reply-To: <482805.rc2719081501@nixpkgs.nixlore.dev>
References: <482805@nixpkgs.nixlore.dev> <482805.rc2719081501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482805#discussion_r2721118612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-configurator/package.nix b/pkgs/by-name/in/inav-configurator/package.nix
> @@ -27,24 +28,30 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    cp -r inav-configurator $out/opt/inav-configurator/
> +    cp -r INAV\ Configurator-linux-x64/* $out/opt/${pname}/
>      install -m 444 -D $icon $out/share/icons/hicolor/128x128/apps/${pname}.png
>  
>      chmod +x $out/opt/inav-configurator/inav-configurator
> -    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/inav-configurator/inav-configurator
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} --add-flags $out/opt/${pname}/resources/app

Substituting pname like this. It doesn't really work with overrideAttrs and with the finalAttrs pattern it often produces wrong results.
