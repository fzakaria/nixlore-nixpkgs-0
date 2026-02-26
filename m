From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Thu, 26 Feb 2026 20:19:58 +0000
Message-ID: <486997.rc2861110600@nixpkgs.nixlore.dev>
In-Reply-To: <486997.rc2855565384@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.rc2855565384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2861110600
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

> (See also `llvmPackages_*` putting different versions together at the top level.)

On the other hand, there are no `llvmPackages.*` attrs equivalent to the `llvmPackages_*` attrs, while `winePackages_stable` is equivalent to `winePackages.stable`.

For consistency, I'd probably go for either adding no aliases at all or for adding `winePackages_*` aliases for all `winePackages.*` attrs (maybe excluding the `*Full` ones?). But yeah, matter of taste :)
(...and a nitpick, of course)
