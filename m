From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Thu, 05 Feb 2026 21:22:11 +0000
Message-ID: <479811.rc2771214139@nixpkgs.nixlore.dev>
In-Reply-To: <479811.rc2771160814@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev> <479811.rc2771160814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#discussion_r2771214139
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix b/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    substituteInPlace $out/share/applications/PandoraLauncher.desktop \
> +    --replace-fail "Icon=com.moulberry.PandoraLauncher" "Icon=PandoraLauncher"
> +
> +    for size in 16 32 48 256; do
> +      install -Dm444 package/windows_icons/icon_"$size"x"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/PandoraLauncher.png
> +    done
> +  '';

This could go into `buildPhase` but I think it's better to keep it in the  `preBuild` as it isn't the launcher build itself. Installing the images and .desktop file should probably go into the `installPhase` but this would override the default `installPhase` of rust, so yea.
