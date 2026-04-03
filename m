From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Fri, 03 Apr 2026 07:41:39 +0000
Message-ID: <504934.rc3031845235@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031456946@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031456946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3031845235
X-GitHub-Login: raboof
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

is this really a pattern we want to push even in 'simple' cases like this? do we have that written down in a style guide somewhere yet?
