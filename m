From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawy: init at 1.0.0-alpha-unstable-2025-11-16
Date: Mon, 17 Nov 2025 02:57:43 +0000
Message-ID: <462071.rc2532508645@nixpkgs.nixlore.dev>
In-Reply-To: <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
References: <462071@nixpkgs.nixlore.dev> <462071.patch.70f8fa6e1268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462071#discussion_r2532508645
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/drawy/package.nix b/pkgs/by-name/dr/drawy/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = with qt6; [
> +    qtbase
> +    qttools
> +  ];
> +
> +  postInstall = ''
> +    for size in 16 32 256 512; do
> +      iconDir="$out/share/icons/hicolor/\"$size\"x\"$size\"/apps"

```suggestion
      iconDir="$out/share/icons/hicolor/''${size}x''${size}/apps"
```

```
=> tree ./results/drawy-x86_64-linux/
./results/drawy-x86_64-linux/
├── bin
│   └── drawy
└── share
    ├── applications
    │   └── drawy.desktop
    └── icons
        └── hicolor
            ├── "16"x"16"
            │   └── apps
            │       └── drawy.png
            ├── "256"x"256"
            │   └── apps
            │       └── drawy.png
            ├── "32"x"32"
            │   └── apps
            │       └── drawy.png
            ├── "512"x"512"
            │   └── apps
            │       └── drawy.png
            └── scalable
                └── apps
                    └── drawy.svg
```
