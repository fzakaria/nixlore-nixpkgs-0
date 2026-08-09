From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 05:23:54 +0000
Message-ID: <550592.rc3742743189@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.c097e927743b@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.c097e927743b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742743189
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
> @@ -140,7 +149,12 @@ let
> [...]
>      strictDeps = true;
>  
> -    cmakeFlags = [ "-DQT_MAJOR_VERSION=6" ] ++ extraCmakeFlags;
> +    cmakeFlags = [
> +      "-DQT_MAJOR_VERSION=6"
> +    ]
> +    # Defaults to /Applications/KDE https://github.com/KDE/extra-cmake-modules/blob/18cd7d159e32f80db852bc077e4f69462b011e85/kde-modules/KDEInstallDirsCommon.cmake#L241
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DKDE_INSTALL_BUNDLEDIR=Applications" ]

Should probably go into the ECM hook then
