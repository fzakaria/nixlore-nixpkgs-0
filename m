From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubase: init at 0-unstable-2024-03-07
Date: Thu, 25 Sep 2025 10:35:54 +0000
Message-ID: <445994.rc2378617089@nixpkgs.nixlore.dev>
In-Reply-To: <445994.rc2378560943@nixpkgs.nixlore.dev>
References: <445994@nixpkgs.nixlore.dev> <445994.rc2378560943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445994#discussion_r2378617089
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubase/package.nix b/pkgs/by-name/ub/ubase/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ libxcrypt ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  buildFlags = [ "ubase-box" ];
> +  installTargets = [ "ubase-box-install" ];
> +

I verified these settings 3 times :D I think using native Nix variables is cleaner than having a custom postInstall. These tests validate the presence of box binaries:

https://github.com/NixOS/nixpkgs/pull/445891/files#diff-4b817abbc718cd6bda318d2914417801b8189ed491ea1098a843fe3f3d7e8c15R37

https://github.com/NixOS/nixpkgs/pull/445994/files#diff-5d078d1d542aa6ae610b67c388c2393b3e9678e04288795ee8fc9765ee1aa7b2R70
