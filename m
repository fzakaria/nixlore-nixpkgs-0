From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:24:57 +0000
Message-ID: <444054.rc2361086960@nixpkgs.nixlore.dev>
In-Reply-To: <444054.rc2361016821@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.rc2361016821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361086960
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
> @@ -1,28 +1,50 @@
> [...]
> +  buildInputs = [ gklib ] ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
> +
> +  preConfigure = ''
> +    make config
> +  '';
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "GKLIB_PATH" "${gklib}")

I think we don't need GKLIB_PATH if gcc/cmake can find the headers/libraries via NIX_CFLAGS_COMPILE/NIX_LDFLAGS
