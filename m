From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] metis: 5.1.0 -> 5.2.1 + cmake4 patch; gklib: init at 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 20:15:56 +0000
Message-ID: <444054.rc2361049713@nixpkgs.nixlore.dev>
In-Reply-To: <444054.rc2361016821@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev> <444054.rc2361016821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054#discussion_r2361049713
X-GitHub-Login: LunNova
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

:thinking: upstream cmake does still try to use this but everything works out without it because of implicit NIX_CFLAGS_COMPILE -isystem from buildInputs

```cmake
include_directories(${GKLIB_PATH}/include)
link_directories(${GKLIB_PATH}/lib)
```
