From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Tue, 20 Oct 2026 13:06:17 +0000
Message-ID: <574139.rc4325266208@nixpkgs.nixlore.dev>
In-Reply-To: <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.patch.f69656dd89fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4325266208
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    install -Dm444 ${appimageContents}/usr/share/applications/epic-games-launcher.desktop \
> +      -t $out/share/applications
> +    substituteInPlace $out/share/applications/epic-games-launcher.desktop \
> +      --replace-fail 'Exec=EpicGamesLauncher' 'Exec=epic-games-launcher'
> +
> +    for size in 32x32 128x128 256x256@2; do
> +      install -Dm444 ${appimageContents}/usr/share/icons/hicolor/$size/apps/EpicGamesLauncher.png \
> +        -t $out/share/icons/hicolor/$size/apps

```suggestion
      --replace-fail 'Exec=EpicGamesLauncher' 'Exec=epic-games-launcher' \
      --replace-fail 'Icon=EpicGamesLauncher' 'Icon=epic-games'

    for size in 32x32 128x128 256x256@2; do
      install -Dm444 ${appimageContents}/usr/share/icons/hicolor/$size/apps/EpicGamesLauncher.png \
        $out/share/icons/hicolor/$size/apps/epic-games.png
```

This way the icon from papirus-theme (at least, I haven't checked other themes) can be used and the official ones become a fallback
