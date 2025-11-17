From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: fix et/wpp/wpspdf failure to launch with no mode configured
Date: Mon, 17 Nov 2025 15:32:15 +0000
Message-ID: <462142.rc2534545800@nixpkgs.nixlore.dev>
In-Reply-To: <462142.rc2534518242@nixpkgs.nixlore.dev>
References: <462142@nixpkgs.nixlore.dev> <462142.rc2534518242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462142#discussion_r2534545800
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
> @@ -139,6 +139,11 @@ stdenv.mkDerivation {
>      # libmysqlclient dependency
>      patchelf --replace-needed libmysqlclient.so.18 libmysqlclient.so $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
>      patchelf --add-rpath ${libmysqlclient}/lib/mariadb $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
> +    # fix et/wpp/wpspdf failure to launch with no mode configured

I mean you patched every executable in the path. Do other executables get broken?
