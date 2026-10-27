From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Tue, 27 Oct 2026 16:51:29 +0000
Message-ID: <574139.rc4391589641@nixpkgs.nixlore.dev>
In-Reply-To: <574139.rc4325266208@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.rc4325266208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4391589641
X-GitHub-Login: no-mood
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

Thanks for the suggestion :)
However, I think it's more appropriate to keep upstream's default icon name. The launcher has just been released, so I'd say it's up to icon themes to provide an icon under the right name (which I expect will happen anyway), rather than changing upstream's behavior here
