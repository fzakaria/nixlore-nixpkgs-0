From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Thu, 16 Apr 2026 20:57:27 +0000
Message-ID: <504934.rc3096324284@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031456946@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031456946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3096324284
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      cp -r common/documentserver-example/welcome $out/var/www/onlyoffice/documentserver-example
> +
> +      mkdir -p $out/var/www/onlyoffice/documentserver
> +
> +      # equivalent of usr/bin/documentserver-flush-cache.sh,
> +      # busts cache also when fonts collection changes
> +      mkdir $out/var/www/onlyoffice/documentserver/web-apps
> +      ${lndir}/bin/lndir -silent ${x2t.components.web-apps} $out/var/www/onlyoffice/documentserver/web-apps

It seems that a `.exe` attribute would pay off in terms of UX, without performance cost:
- https://github.com/NixOS/nixpkgs/pull/510543

The increase in allocation is offset by better collectability. Eval times appear shorter.

I think it'd be nice. Wdyt?
