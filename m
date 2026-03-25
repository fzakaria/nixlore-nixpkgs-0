From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 15:10:15 +0000
Message-ID: <461699.rc2988916757@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988916757
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
> @@ -0,0 +1,192 @@
> [...]
> +          "NATIVE=osx"
> +          "CLANG=1"
> +          "OSX_MIN=${stdenv.hostPlatform.darwinMinVersion}"
> +        ];
> +
> +      cmakeFlags = cmakeFlags ++ [
> +        (lib.cmakeBool "USE_PREFIX_DATA_DIR" true)
> +        (lib.cmakeBool "CURSES" (!finalAttrs.hasTiles))

By the way, is it possible to have both `cataclysm-tiles` and `cataclysm-curses` be built? Because in that case we could have both `hasTiles` and `hasCurses` and assert `hasTiles || hasCurses`, which, if possible in the build system, we could even seperate outputs as to reduce build/diskspace cost.
