From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:16:01 +0000
Message-ID: <504934.rc3068665456@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068665456
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +      echo "[]" > $out/var/www/onlyoffice/documentserver/sdkjs-plugins/plugin-list-default.json
> +
> +      mkdir -p $out/var/www/onlyoffice/documentserver/server/schema
> +      cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema
> +
> +      ## required for bwrap --bind
> +      chmod u+w $out/var
> +      mkdir -p $out/var/lib/onlyoffice

It looks like this isn't used in the main derivation? Why is this here?
