From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-net: init at 3.2.0
Date: Wed, 03 Jun 2026 20:50:44 +0000
Message-ID: <527705.rc3351835984@nixpkgs.nixlore.dev>
In-Reply-To: <527705.patch.4a5742ce72a4@nixpkgs.nixlore.dev>
References: <527705@nixpkgs.nixlore.dev> <527705.patch.4a5742ce72a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527705#discussion_r3351835984
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-net/package.nix b/pkgs/by-name/sd/sdl3-net/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +    (lib.cmakeBool "SDLNET_SAMPLES_INSTALL" true)
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput "libexec/installed-tests" "$out"

I wonder, would a separate `installedTests` output make sense to not put unnecessary boat on peoples systems by default?
