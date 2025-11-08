From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 08 Nov 2025 17:14:16 +0000
Message-ID: <446679.rc2507022956@nixpkgs.nixlore.dev>
In-Reply-To: <446679.patch.33f04ffa8457@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev> <446679.patch.33f04ffa8457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679#discussion_r2507022956
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2571,7 +2571,7 @@ with pkgs;
>  
>    cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
>  
> -  ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
> +  ckb-next = kdePackages.callPackage ../tools/misc/ckb-next { };

Please don't do `kdePackages.callPackage` (or `qt6.callPackage`). Instead `qt6` should be an argument to your package, using packages by explicit `qt6.qtbase` (and all the other qt packages you need). Then you can use a regular `callPackage` (or, even better, move the package to `pkgs/by-name`)
