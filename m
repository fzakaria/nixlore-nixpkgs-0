From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] winePackages: Untangle, remove a lot of indirection
Date: Wed, 04 Feb 2026 19:36:53 +0000
Message-ID: <486997.rc2765683873@nixpkgs.nixlore.dev>
In-Reply-To: <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
References: <486997@nixpkgs.nixlore.dev> <486997.patch.84f8a8a12f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486997#discussion_r2765683873
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12998,51 +12998,29 @@ with pkgs;
>  
>    wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
>  
> -  winePackagesFor =

This function was a lie in that it wasn't actually open-ended: if one passed a string which was not an attribute of a map inside --- one that that could *not* be extended in any easy manner --- it would fail.
