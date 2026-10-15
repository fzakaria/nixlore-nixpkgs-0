From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Thu, 15 Oct 2026 11:45:24 +0000
Message-ID: <574139.rc4282543242@nixpkgs.nixlore.dev>
In-Reply-To: <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4282543242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      -t $out/share/applications
> +    substituteInPlace $out/share/applications/epic-games-launcher.desktop \
> +      --replace-fail 'Exec=EpicGamesLauncher' 'Exec=epic-games-launcher'
> +
> +    for size in 32x32 128x128 256x256@2; do
> +      install -Dm444 ${finalAttrs.contents}/usr/share/icons/hicolor/$size/apps/EpicGamesLauncher.png \
> +        -t $out/share/icons/hicolor/$size/apps
> +    done

Does the icon work if the desktop file and exe are named differently?
