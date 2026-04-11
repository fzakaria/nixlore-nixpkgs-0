From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:14:25 +0000
Message-ID: <504934.rc3068664145@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068664145
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +
> +      # we don't currently support sdkjs plugins in NixOS
> +      # https://github.com/ONLYOFFICE/build_tools/blob/master/scripts/deploy_server.py#L130
> +      mkdir -p $out/var/www/onlyoffice/documentserver/sdkjs-plugins
> +      echo "[]" > $out/var/www/onlyoffice/documentserver/sdkjs-plugins/plugin-list-default.json
> +
> +      mkdir -p $out/var/www/onlyoffice/documentserver/server/schema
> +      cp -r ${server-src}/schema/* $out/var/www/onlyoffice/documentserver/server/schema

Nitpick: would you mind opening (and linking to in comments) upstream issues for not following symlinks? I'd do it myself except I'm not familiar with the codebase and don't have the time to test every instance of not following symlinks myself.
