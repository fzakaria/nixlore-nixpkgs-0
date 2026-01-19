From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: allow using custom fonts
Date: Mon, 19 Jan 2026 12:16:07 +0000
Message-ID: <481367.rc2704527058@nixpkgs.nixlore.dev>
In-Reply-To: <481367.patch.f9576bd74df7@nixpkgs.nixlore.dev>
References: <481367@nixpkgs.nixlore.dev> <481367.patch.f9576bd74df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481367#discussion_r2704527058
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
> @@ -104,10 +157,20 @@ let
> [...]
> -      cp -r ${x2t.components.sdkjs} $out/var/www/onlyoffice/documentserver/sdkjs
> +
> +      # equivalent of usr/bin/documentserver-flush-cache.sh,
> +      # busts cache also when fonts collection changes
> +      mkdir $out/var/www/onlyoffice/documentserver/web-apps
> +      ${lndir}/bin/lndir -silent ${x2t.components.web-apps} $out/var/www/onlyoffice/documentserver/web-apps
> +      mv $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js{,.orig}
> +      sed -e "s/{{HASH_POSTFIX}}/$(basename $out | cut -d '-' -f 1)/" $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js.orig > $out/var/www/onlyoffice/documentserver/web-apps/apps/api/documents/api.js

(This is not new but moved from `x2t.components.web-apps` to here. This way the cache is correctly busted when the fonts collection changes, without causing an unnecessarily big rebuild of the `web-apps` npm stuff)
