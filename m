From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-cn: fix et/wpp/wpspdf failure to launch with no mode configured
Date: Mon, 17 Nov 2025 15:30:17 +0000
Message-ID: <462142.rc2534539207@nixpkgs.nixlore.dev>
In-Reply-To: <462142.rc2534518242@nixpkgs.nixlore.dev>
References: <462142@nixpkgs.nixlore.dev> <462142.rc2534518242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462142#discussion_r2534539207
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
> @@ -139,6 +139,11 @@ stdenv.mkDerivation {
>      # libmysqlclient dependency
>      patchelf --replace-needed libmysqlclient.so.18 libmysqlclient.so $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
>      patchelf --add-rpath ${libmysqlclient}/lib/mariadb $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
> +    # fix et/wpp/wpspdf failure to launch with no mode configured

None, this issue has also been reported in the [AUR](https://aur.archlinux.org/packages/wps-office-cn). The corresponding [solution](https://aur.archlinux.org/packages/wps-office-cn#comment-1044131) is to manually add the mode configuration in the configuration file. But this method is not applicable for Nix, so we are considering modifying the startup script.
