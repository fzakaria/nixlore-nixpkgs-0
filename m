From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 21:03:56 +0000
Message-ID: <444054.rc2361195713@nixpkgs.nixlore.dev>
In-Reply-To: <444054.rc2361188907@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.rc2361188907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361195713
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
> @@ -1,34 +1,55 @@
> [...]
> -    cmake
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ gklib ] ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
> +
> +  preConfigure = ''
> +    make config

The bit we care about is that it copies some files to xinclude which are required for the build.

https://github.com/KarypisLab/METIS/blob/a6e6a2cfa92f93a3ee2971ebc9ddfc3b0b581ab2/Makefile#L69-L77
