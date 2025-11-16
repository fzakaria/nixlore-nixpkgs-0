From: "quarterstar" <quarterstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sun, 16 Nov 2025 12:22:23 +0000
Message-ID: <462071.rc2531920649@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2531920649
X-GitHub-Login: quarterstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = with qt6; [
> +    qtbase
> +    qttools
> +  ];
> +

For parity with upstream PR, add this:
```nix
  installPhase = ''
    runHook preInstall

    install -Dm755 drawy $out/bin/drawy

    for desktop_file in "$desktopItem/share/applications/*"; do
      install -Dm644 $desktop_file $out/share/applications/$(basename $desktop_file)
    done

    install -Dm644 ${./assets/logo-16.png} $out/share/icons/hicolor/16x16/apps/drawy.png
    install -Dm644 ${./assets/logo-32.png} $out/share/icons/hicolor/32x32/apps/drawy.png
    install -Dm644 ${./assets/logo-256.png} $out/share/icons/hicolor/256x256/apps/drawy.png
    install -Dm644 ${./assets/logo-512.png} $out/share/icons/hicolor/512x512/apps/drawy.png
    install -Dm644 ${./assets/logo.svg} $out/share/icons/hicolor/scalable/apps/drawy.svg

    runHook postInstall
  '';
```
