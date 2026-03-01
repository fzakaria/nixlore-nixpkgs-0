From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Sun, 01 Mar 2026 15:52:57 +0000
Message-ID: <486997.rc2869272494@nixpkgs.nixlore.dev>
In-Reply-To: <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2869272494
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
> @@ -38,99 +40,104 @@ let
> [...]
> +          perl
> +          python3
> +          gitMinimal
> +          ;
> +        pkgArches = [ pkgsi686Linux ];
> +        geckos = [ gecko32 ];
> +        mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc ];
> +        monos = [ mono ];

This is passing 64-bit build of Mono to otherwise 32-bit build because only platform-independent parts of Mono are used, do I understand it correctly?
