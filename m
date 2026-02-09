From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Mon, 09 Feb 2026 11:53:47 +0000
Message-ID: <488395.rc2782218928@nixpkgs.nixlore.dev>
In-Reply-To: <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2782218928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -65,41 +67,81 @@ in
> [...]
> +                {
> +                  nativeBuildInputs = [ buildPackage ];
> +                  preferLocalBuild = true;
> +                }
> +                ''
> +                  echo "MANDB_MAP ${cfg.manualPages}/share/man $out" > man.conf
> +                  mandb -C man.conf -pscq
> +                '';

BTW Maybe it'd be nicer to put a different value here depending on `cfg.generateCachesAtRuntime` and `config.documentation.man.generateCaches`? Then the condition below will be easier to read and maintain (IMO).
