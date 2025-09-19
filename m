From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 19 Sep 2025 14:35:45 +0000
Message-ID: <443520.rc2363114433@nixpkgs.nixlore.dev>
In-Reply-To: <443520.rc2362787620@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev> <443520.rc2362787620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#discussion_r2363114433
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aic8800/default.nix b/pkgs/os-specific/linux/aic8800/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  makeFlags = kernelModuleMakeFlags ++ [
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    dpkg-source --before-build .

AIC provides SDK releases in archives without git history. To work with this, the `src` folder in our repo is exact extract from said archives, and we mandate all additional code changes to `debian/patches`, which are applied to `src` during Debian package build. This way the original folder can be simply nuked when we need to update, while additional changes are not lost.

This call is to apply those patches to the `src` folder.
