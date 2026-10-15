From: "no-mood" <no-mood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Thu, 15 Oct 2026 15:02:26 +0000
Message-ID: <574139.rc4284656918@nixpkgs.nixlore.dev>
In-Reply-To: <574139.rc4282543242@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev> <574139.rc4282543242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#discussion_r4284656918
X-GitHub-Login: no-mood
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

Yes, tested and it works.
AFAIK there are two ways a running window gets matched to its desktop file (and so to its icon):

1. the window's `app_id` (or `WM_CLASS` on X11) matches the desktop file name, i.e. `EpicGamesLauncher` → `EpicGamesLauncher.desktop`;
2. as a fallback, the `app_id` matches the `StartupWMClass` key in the desktop file.

As you point out, the first one fails here, since upstream ships the desktop file as `epic-games-launcher.desktop` while the window's `app_id` is `EpicGamesLauncher`. But the fallback works, since the file has `StartupWMClass=EpicGamesLauncher`. The icon in the app launcher works anyway, since it's looked up through `Icon=EpicGamesLauncher`, which is the name the icons are installed under in hicolor.

The desktop file could be renamed to `EpicGamesLauncher.desktop`, diverging from upstream's naming, so it matches the `app_id` directly. What would you prefer?
