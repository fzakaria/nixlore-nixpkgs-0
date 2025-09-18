From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:58:27 +0000
Message-ID: <444054.rc2361186491@nixpkgs.nixlore.dev>
In-Reply-To: <444054.patch.47fec8041dac@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.patch.47fec8041dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361186491
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "GKlib";
> +    rev = "6e7951358fd896e2abed7887196b6871aac9f2f8";
> +    hash = "sha256-jT0hT5Y3E8GnE8OJWzDj5rtz9s59sMEXLduUnBV0I0Y=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;

Should be `isClang` like the other package?
