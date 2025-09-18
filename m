From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:57:28 +0000
Message-ID: <444054.rc2361184801@nixpkgs.nixlore.dev>
In-Reply-To: <444054.patch.47fec8041dac@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.patch.47fec8041dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361184801
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "OPENMP" true)
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +    # https://github.com/KarypisLab/GKlib/issues/11#issuecomment-1532597211
> +    (lib.cmakeBool "NO_X86" (!stdenv.hostPlatform.isx86_64))

Wonder if this should be `isx86`. (But it doesn’t really matter.)
