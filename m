From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Sun, 16 Nov 2025 05:01:13 +0000
Message-ID: <462071.rc2531293435@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2531293435
X-GitHub-Login: Aleksanaa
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

```suggestion

  postInstall = ''
    install -Dm644 deploy/appimage/AppDir/usr/share/applications/drawy.desktop -t $out/share/applications
    install -Dm644 assets/logo.svg $out/share/icons/hicolor/scalable/apps/drawy.svg
  '';

```
