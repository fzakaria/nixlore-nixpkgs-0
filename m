From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Wed, 25 Feb 2026 21:20:50 +0000
Message-ID: <486997.rc2855565384@nixpkgs.nixlore.dev>
In-Reply-To: <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2855565384
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12476,18 +12476,15 @@ with pkgs;
>  
>    wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
>  
> -  winePackagesFor = wineBuild: callPackage ./wine-packages.nix { inherit wineBuild; };
> +  winePackages = callPackage ./wine-packages.nix { };
> +  winePackages_stable = winePackages.stable;

Do we need the `winePackages_stable` alias? I feel like it only adds to the confusion.
