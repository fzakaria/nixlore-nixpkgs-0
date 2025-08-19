From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kylin-virtual-keyboard: init at 4.20.1.0
Date: Tue, 19 Aug 2025 04:43:27 +0000
Message-ID: <432767.rc2284043733@nixpkgs.nixlore.dev>
In-Reply-To: <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
References: <432767@nixpkgs.nixlore.dev> <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432767#discussion_r2284043733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    libsForQt5.qtdeclarative
> +    libsForQt5.qtquickcontrols2
> +    libsForQt5.qtsvg
> +    fcitx5
> +    libsForQt5.fcitx5-qt
> +    libsForQt5.kwindowsystem
> +    gsettings-qt
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    pkg-config
    glib
  ]
  ++ (with libsForQt5; [
    wrapQtAppsHook
    qtgraphicaleffects
  ]);

  buildInputs = [
    fcitx5
    gsettings-qt
  ]
  ++ (with libsForQt5; [
    qtbase
    qtdeclarative
    qtquickcontrols2
    qtsvg
    fcitx5-qt
    kwindowsystem
  ]);
```
