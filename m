From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sun, 08 Mar 2026 02:04:38 +0000
Message-ID: <463065.rc2901120383@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2901120383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,150 @@
> [...]
> +      gmp.override { withStatic = true; }
> +    }/include -DULL_NO_UL -DBITS_PER_GMP_ULONG=64|' factor/lasieve5_64/Makefile
> +
> +    sed -i '/-I.*mingw.*include/d' factor/lasieve5_64/Makefile
> +
> +    substituteInPlace factor/lasieve5_64/Makefile --replace-fail '../../../gmp-install/mingw' '${
> +      gmp.override { withStatic = true; }
> +    }'

Please place the static gmp on a variable in a let in above
