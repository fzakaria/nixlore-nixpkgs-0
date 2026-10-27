From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages: remove unused stdenv argument
Date: Tue, 27 Oct 2026 07:23:17 +0000
Message-ID: <528088.rc4386055173@nixpkgs.nixlore.dev>
In-Reply-To: <528088.patch.2f71f0812768@nixpkgs.nixlore.dev>
References: <528088@nixpkgs.nixlore.dev> <528088.patch.2f71f0812768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528088#discussion_r4386055173
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6908,37 +6917,13 @@ with pkgs;
> [...]
> -        generateSplicesForMkScope
> -        pkgsHostTarget
> -        kdePackages
> -        ;
> -      inherit stdenv;
> -    }
> -  );
> +  qt6Packages = recurseIntoAttrs (callPackage ./qt6-packages.nix { });

Doesn't `callPackage` on a set also create `.override` on the package set?
