From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:59:59 +0000
Message-ID: <444054.rc2361188907@nixpkgs.nixlore.dev>
In-Reply-To: <444054.patch.7f8cf3a9557f@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.patch.7f8cf3a9557f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361188907
X-GitHub-Login: emilazy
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

Dare I ask what this is doing?
