From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Thu, 26 Feb 2026 03:31:48 +0000
Message-ID: <486997.rc2856693383@nixpkgs.nixlore.dev>
In-Reply-To: <486997.rc2855565384@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.rc2855565384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2856693383
X-GitHub-Login: Ericson2314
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

We don't need it, nope.

I thought packages taking the entire `winePackages` i.e. all versions was kinda overkill for a `callPackage`d parameter, but that is a matter of taste.

(See also `llvmPackages_*` putting different versions together at the top level.)
