From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Thu, 16 Apr 2026 17:13:21 +0000
Message-ID: <504934.rc3095031531@nixpkgs.nixlore.dev>
In-Reply-To: <504934.rc3031456946@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.rc3031456946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3095031531
X-GitHub-Login: Pandapip1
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

> Doesn't that conflict with the advice to move from runCommand to mkDerivation and put the dependencies in nativeBuildInputs? Since people do that we can't expect overlays that change the main program to work anyway, right?

That's a fair point I hadn't thought about. I'll have to think on that.

> https://nixos.org/manual/nixpkgs/unstable/ also still uses the {pkg}/bin/pkg pattern in a bunch of places and doesn't document a clear preference.

Instances of that pattern should 100% be replaced with `lib.getExe` or `lib.getExe'`.
